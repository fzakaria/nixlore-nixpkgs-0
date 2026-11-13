From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: fix cross-compilation
Date: Fri, 13 Nov 2026 15:08:27 +0000
Message-ID: <587561.c6856937009@nixpkgs.nixlore.dev>
In-Reply-To: <587561@nixpkgs.nixlore.dev>
References: <587561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587561#issuecomment-6856937009
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> buildPackages.stdenv.cc might have a hook to add it? 

Yeah it's added by wrapCC https://github.com/NixOS/nixpkgs/blob/203d58e0c0cf240604d782ad7870c30b0ad3f7ff/pkgs/build-support/cc-wrapper/setup-hook.sh#L119
