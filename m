From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] librelane: allow ciel 3.x; pdk-ciel: 2.6.1 -> 3.0.0
Date: Wed, 07 Oct 2026 17:29:57 +0000
Message-ID: <566725.c6043227225@nixpkgs.nixlore.dev>
In-Reply-To: <566725@nixpkgs.nixlore.dev>
References: <566725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566725#issuecomment-6043227225
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Faster interim fix than waiting on the full default-boost bump (#571409, mass rebuild): #571439 pins just \`openroad\` to \`boost192\`. Verified it fixes the segfault and openroad's full test suite passes — should unblock \`librelane\` here.
