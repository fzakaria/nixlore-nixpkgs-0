From: "jeffutter" <jeffutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlwifi: firmware load issues; wifi interface not appearing in nmcli
Date: Sun, 09 Nov 2025 23:42:48 +0000
Message-ID: <454246.c3508954489@nixpkgs.nixlore.dev>
In-Reply-To: <454246@nixpkgs.nixlore.dev>
References: <454246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454246#issuecomment-3508954489
X-GitHub-Login: jeffutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running into this issue too. I was working around it with `boot.kernelPackages = pkgs.linuxPackages_6_16` but now that errors with: `linux 6.16 was removed because it reached its end of life upstream` 

Fwiw, It does seem like the firmware is included? but won't load?

```
❯ ls /nix/store/991xwdsrhqkwwkrxym5dmadmzcfdnfgf-linux-firmware-20251021-zstd/lib/firmware/ | rg ma-b0-gf-a0-89
iwlwifi-ma-b0-gf-a0-89.ucode.zst -> intel/iwlwifi/iwlwifi-ma-b0-gf-a0-89.ucode.zst
```
