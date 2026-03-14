From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadbranch: init at 0.3.0
Date: Sat, 14 Mar 2026 19:23:55 +0000
Message-ID: <499892.rc2935722641@nixpkgs.nixlore.dev>
In-Reply-To: <499892.patch.637e568126e6@nixpkgs.nixlore.dev>
References: <499892@nixpkgs.nixlore.dev> <499892.patch.637e568126e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499892#discussion_r2935722641
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deadbranch/package.nix b/pkgs/by-name/de/deadbranch/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    hash = "sha256-8KNo/6hdeBY8RbLlXt2gpLCk2DfvSuoeXJ0oh2NDX2s=";
> +  };
> +
> +  cargoHash = "sha256-iY39RBA0fl/BpX6mlCH2bHuN+XsLdq4f7CTzjHz9Ots=";
> +
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  nativeCheckInputs = [ git ];

```suggestion
  nativeCheckInputs = [ gitMinimal ];
```
