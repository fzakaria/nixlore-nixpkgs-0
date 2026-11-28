From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pharo: 10.3.4+3.884643b -> 10.3.13
Date: Sat, 28 Nov 2026 11:46:37 +0000
Message-ID: <584815.rc4726836581@nixpkgs.nixlore.dev>
In-Reply-To: <584815.patch.bc715caffe61@nixpkgs.nixlore.dev>
References: <584815@nixpkgs.nixlore.dev> <584815.patch.bc715caffe61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584815#discussion_r4726836581
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/pharo/package.nix b/pkgs/by-name/ph/pharo/package.nix

> Dropped the preBuild that created version.info, not needed anymore and pharo --version still reports the right version

Consider adding the [versionCheckHook](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook)
