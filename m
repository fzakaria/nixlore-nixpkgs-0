From: "AndrezHP" <AndrezHP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some packages may fail to compile with GCC 15
Date: Sat, 03 Jan 2026 12:37:52 +0000
Message-ID: <475479.c3707027701@nixpkgs.nixlore.dev>
In-Reply-To: <475479@nixpkgs.nixlore.dev>
References: <475479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475479#issuecomment-3707027701
X-GitHub-Login: AndrezHP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can anyone explain why this change breaking this many packages was necessary? It doesn't seem like the right solution even if it now really is necessary to build everything with GCC 15. Could this have been a smoother transition if each package was separately patched by explicitly bumping to GCC 15 for that build and fixing it if necessary (and perhaps implement a warning for unpatched packages if the transition should be forced)?
