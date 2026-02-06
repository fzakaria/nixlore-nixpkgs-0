From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: add setting keepBootedSystemEntry
Date: Fri, 06 Feb 2026 12:45:27 +0000
Message-ID: <487542.c3860245995@nixpkgs.nixlore.dev>
In-Reply-To: <487542@nixpkgs.nixlore.dev>
References: <487542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487542#issuecomment-3860245995
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

testing this pr with 

```
  disabledModules = [ "system/boot/loader/grub/grub.nix" ];
  imports = [
    "${inputs.nixpkgs-487542}/nixos/modules/system/boot/loader/grub/grub.nix"
  ];
  boot.loader.grub.keepBootedSystemEntry = true;
```
