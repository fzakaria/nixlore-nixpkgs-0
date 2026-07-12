From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: system-cl-interpol
Date: Sun, 12 Jul 2026 19:20:11 +0000
Message-ID: <483454.c4952440183@nixpkgs.nixlore.dev>
In-Reply-To: <483454@nixpkgs.nixlore.dev>
References: <483454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483454#issuecomment-4952440183
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell, this is not a nixpkgs bug, because it uses [mac-app-util](https://github.com/hraban/mac-app-util), which uses [cl-nix-lite](https://github.com/hraban/cl-nix-lite), which sidesteps nixpkgs for lisp packages. Lmk if I missed something. 👍
