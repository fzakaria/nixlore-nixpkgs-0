From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixbox: init at 0.2.0
Date: Wed, 26 Aug 2026 17:32:47 +0000
Message-ID: <556671.rc3865189937@nixpkgs.nixlore.dev>
In-Reply-To: <556671.patch.0cfd4af88a63@nixpkgs.nixlore.dev>
References: <556671@nixpkgs.nixlore.dev> <556671.patch.0cfd4af88a63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556671#discussion_r3865189937
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixbox/package.nix b/pkgs/by-name/ni/nixbox/package.nix

```suggestion
  meta = {
    description = "TUI package manager for NixOS that wires selections into your flake + home-manager config";
    homepage = "https://github.com/SINGH-RAJVEER/nix-box";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ rajveer ];
    mainProgram = "nixbox";
    platforms = lib.platforms.linux;
  };
```
We don't need most of `lib`, so we can just use the parts that we need.
