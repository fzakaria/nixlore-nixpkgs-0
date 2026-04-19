From: "DCR95" <DCR95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.luks.cryptoModules: aes_generic not found with Linux 7.0
Date: Sun, 19 Apr 2026 09:48:46 +0000
Message-ID: <511100.c4275634710@nixpkgs.nixlore.dev>
In-Reply-To: <511100@nixpkgs.nixlore.dev>
References: <511100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511100#issuecomment-4275634710
X-GitHub-Login: DCR95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks 👍  , I just move from : 
```
{
  boot.kernelPackages = pkgs.linuxPackages_latest;
}
```
to 
```
{
  boot.kernelPackages = pkgs.linuxPackages;
}
```
I will back to latest in few days.
