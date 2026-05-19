From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gdm: fix greeter
Date: Tue, 19 May 2026 02:30:48 +0000
Message-ID: <517777.c4483910837@nixpkgs.nixlore.dev>
In-Reply-To: <517777@nixpkgs.nixlore.dev>
References: <517777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517777#issuecomment-4483910837
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The patch looks benign to me, so I’m going to merge this to unblock GNOME 50 for the cycle. Sorry to the GNOME team if this is overstepping; please feel free to revert if necessary.

i overlooked that this workaround broke the accessibility tools in gdm, I opened another PR to fix that: https://github.com/NixOS/nixpkgs/pull/521789
