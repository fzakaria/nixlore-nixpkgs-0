From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hop: drop
Date: Sat, 08 Nov 2025 19:28:35 +0000
Message-ID: <459832.rc2507085589@nixpkgs.nixlore.dev>
In-Reply-To: <459832.patch.a77aa2b0c1c1@nixpkgs.nixlore.dev>
References: <459832@nixpkgs.nixlore.dev> <459832.patch.a77aa2b0c1c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459832#discussion_r2507085589
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -703,6 +703,7 @@ mapAliases {
>    himitsu-firefox = throw "himitsu-firefox has been removed because it has been marked as broken since at least November 2024."; # Added 2025-10-11
>    hiPrio = warnAlias "'hiPrio' has been removed from pkgs, use `lib.hiPrio` instead" lib.hiPrio; # Added 2025-10-30
>    hobbes = throw "hobbes has been removed, as it does not build with supported LLVM versions"; # Added 2025-08-20
> +  hop = throw "'hop' has been removed due to lack of maintenance";

```suggestion
  hop = throw "'hop' has been removed due to lack of maintenance"; # Added 2025-11-08
```
