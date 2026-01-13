From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charybdis: remove
Date: Tue, 13 Jan 2026 16:47:46 +0000
Message-ID: <479674.rc2687239665@nixpkgs.nixlore.dev>
In-Reply-To: <479674.patch.5b0d9c044739@nixpkgs.nixlore.dev>
References: <479674@nixpkgs.nixlore.dev> <479674.patch.5b0d9c044739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479674#discussion_r2687239665
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -139,6 +139,7 @@ in
>        "cgmanager"
>        "enable"
>      ] "cgmanager was deprecated by lxc and therefore removed from nixpkgs.")
> +    (mkRemovedOptionModule [ "services" "charybdis" ] "The charybdis module has been removed, the project was archived in 2021.")

```suggestion
    (mkRemovedOptionModule [
      "services"
      "charybdis"
    ] "The charybdis module has been removed, the project was archived in 2021.")
```
