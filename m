From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labwc: make systemd dependency optional
Date: Fri, 12 Jun 2026 00:54:00 +0000
Message-ID: <529579.c4686372352@nixpkgs.nixlore.dev>
In-Reply-To: <529579@nixpkgs.nixlore.dev>
References: <529579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529579#issuecomment-4686372352
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is a weird one... `systemd` isn't even actually used at all upstream, they just check for its existence purely at build time... on top of that we don't even directly include `systemd` as a dependency for this package, it is provided indirectly...

thanks for the fix :bowing_man:
