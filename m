From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.modules: document mkOverride
Date: Sun, 27 Sep 2026 10:26:34 +0000
Message-ID: <512758.rc4114982565@nixpkgs.nixlore.dev>
In-Reply-To: <512758.patch.199ee26b8310@nixpkgs.nixlore.dev>
References: <512758@nixpkgs.nixlore.dev> <512758.patch.199ee26b8310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512758#discussion_r4114982565
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1595,17 +1595,65 @@ let
> [...]
> +  mkDefault = mkOverride 1000;
> +
>    defaultOverridePriority = 100;
> -  mkImageMediaOverride = mkOverride 60; # image media profiles can be derived by inclusion into host config, hence needing to override host config, but do allow user to mkForce
> +
> +  /**
> +    Labels a definition with the priority used Image media profiles.
> +    Image media profiles can be derived by inclusion into host config, hence needing to override host config, but do allow user to mkForce.

```suggestion
    Image media profiles can be derived by inclusion into host config, hence needing to override host config, but do allow users to `mkForce`.
```
