From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs-macport: use a different hammer for the `CF_NOESCAPE` bug
Date: Thu, 28 Aug 2025 21:24:19 +0000
Message-ID: <435148.c3234985202@nixpkgs.nixlore.dev>
In-Reply-To: <435148@nixpkgs.nixlore.dev>
References: <435148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435148#issuecomment-3234985202
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy I'm getting this, when trying to build this:
```
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
patching script interpreter paths in ./configure
./configure: interpreter directive changed from "#! /bin/sh" to "/nix/store/3g3sgwpnig8sd0w9wbs7d5gy512r43cq-bash-5.3p3/bin/sh"
configure flags: --prefix=/nix/store/h3raf67dr2w6xs698nkfkwr97yra9sx8-emacs-mac-macport-30.2.50 --disable-build-details --with-modules --without-gif --without-jpeg --without-png --without-tiff --witho>
checking for xcrun... xcrun
checking for make... yes
checking for GNU Make... make
checking build system type... aarch64-apple-darwin24.6.0
checking host system type... aarch64-apple-darwin24.6.0
checking whether the C compiler works... no
configure: error: in '/nix/var/nix/builds/nix-build-emacs-mac-macport-30.2.50.drv-3/source':
configure: error: C compiler cannot create executables
See 'config.log' for more details
```
