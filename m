From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [staging] fix pkgsMusl.stdenv
Date: Tue, 23 Dec 2025 07:26:38 +0000
Message-ID: <473403.c3685502135@nixpkgs.nixlore.dev>
In-Reply-To: <473403@nixpkgs.nixlore.dev>
References: <473403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473403#issuecomment-3685502135
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uploaded.

```
~/git/nixos-infra/terraform main
nix-shell-env %  aws s3 cp --recursive s3://nixpkgs-tarballs/stdenv/x86_64-unknown-linux-musl/8c29968b3a942f2903f90797f9623737c215737c ./
download: s3://nixpkgs-tarballs/stdenv/x86_64-unknown-linux-musl/8c29968b3a942f2903f90797f9623737c215737c/busybox to ./busybox
download: s3://nixpkgs-tarballs/stdenv/x86_64-unknown-linux-musl/8c29968b3a942f2903f90797f9623737c215737c/bootstrap-tools.tar.xz to ./bootstrap-tools.tar.xz

~/git/nixos-infra/terraform main
nix-shell-env % sha256sum bootstrap-tools.tar.xz busybox
5b0038ab424d11d9d20214f070f188af0b8e85adf74f46911bbb51fd8800ecbe  bootstrap-tools.tar.xz
ec6a468f2f6716b851612ed36e6db877cbef4c555321344ff229f4cca68483b4  busybox
```
