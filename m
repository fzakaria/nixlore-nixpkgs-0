From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openscad-unstable
Date: Tue, 21 Jul 2026 10:13:35 +0000
Message-ID: <543373.c5032739909@nixpkgs.nixlore.dev>
In-Reply-To: <543373@nixpkgs.nixlore.dev>
References: <543373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543373#issuecomment-5032739909
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that removing the `-DCMAKE_EXE_LINKER_FLAGS=-fuse-ld=lld` fixes the build. And I cannot reproduce it in an Ubuntu Docker, so probably something specific to nix? From the error messages, it seems that the issue is in `.debug_gdb_scripts`, which I wouldn't worry too much.
Not sure if this is a good fix though.
