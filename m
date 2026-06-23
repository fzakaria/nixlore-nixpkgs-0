From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for zlib
Date: Tue, 23 Jun 2026 20:06:49 +0000
Message-ID: <490999.c4783014201@nixpkgs.nixlore.dev>
In-Reply-To: <490999@nixpkgs.nixlore.dev>
References: <490999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490999#issuecomment-4783014201
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also this one is related: https://github.com/NixOS/nixpkgs/issues/263750
It would be very nice to replace zlib with zlib-ng compat treewide,
fedora did it: https://fedoraproject.org/wiki/Changes/ZlibNGTransition
zlib-ng is built with cmake currently though, which seems to depend on zlib itself according to the above issue and also this comment: https://github.com/NixOS/nixpkgs/pull/491862#issuecomment-3929854767 
So either build system of zlib-ng needs to be changed to autoconf 🤮 or that cmake situation needs to be figured out.
