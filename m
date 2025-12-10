From: "Tomuus" <Tomuus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request to make Steam x86_64-linux package available to download on aarch64-linux
Date: Wed, 10 Dec 2025 07:56:59 +0000
Message-ID: <469326.c3635834645@nixpkgs.nixlore.dev>
In-Reply-To: <469326@nixpkgs.nixlore.dev>
References: <469326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469326#issuecomment-3635834645
X-GitHub-Login: Tomuus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still throws the same error, here's a part of my config
```
{ pkgs, ... }:

{
	nixpkgs.config.allowUnsupportedSystem = true;

  environment.systemPackages = with pkgs; [
		apfs-fuse
		steam
		qemu
		edk2
  ];
}
```
error: i686 Linux package set can only be used with the x86 family.
