From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] floorp: drop, replace with floorp-bin; init at 12.1.4
Date: Thu, 04 Sep 2025 13:44:50 +0000
Message-ID: <439994.rc2322227763@nixpkgs.nixlore.dev>
In-Reply-To: <439994.patch.6a1ef1c2b861@nixpkgs.nixlore.dev>
References: <439994@nixpkgs.nixlore.dev> <439994.patch.6a1ef1c2b861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439994#discussion_r2322227763
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -923,6 +923,8 @@ mapAliases {
>    forgejo-actions-runner = forgejo-runner; # Added 2024-04-04
>    fornalder = throw "'fornalder' has been removed as it is unmaintained upstream"; # Added 2025-01-25
>    foundationdb71 = throw "foundationdb71 has been removed; please upgrade to foundationdb73"; # Added 2024-12-28
> +  floorp = throw "floorp has been replaced with floorp-bin, as building from upstream sources has become unfeasible starting with version 12.x";
> +  floorp-unwrapped = throw "floorp has been replaced with floorp-bin, as building from upstream sources has become unfeasible starting with version 12.x";

```suggestion
  floorp-unwrapped = throw "floorp-unwrapped has been replaced with floorp-bin-unwrapped, as building from upstream sources has become unfeasible starting with version 12.x";
```
