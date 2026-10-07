From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netgen-vlsi: 1.5.323 -> 1.5.324
Date: Wed, 07 Oct 2026 17:29:55 +0000
Message-ID: <570100.c6043226731@nixpkgs.nixlore.dev>
In-Reply-To: <570100@nixpkgs.nixlore.dev>
References: <570100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570100#issuecomment-6043226731
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Faster interim fix than waiting on the full default-boost bump (#571409, mass rebuild): #571439 pins just \`openroad\` to \`boost192\`. Verified it fixes the segfault and openroad's full test suite passes.
