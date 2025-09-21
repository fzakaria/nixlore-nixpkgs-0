From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-enum: init at 0.9.1
Date: Sun, 21 Sep 2025 11:55:48 +0000
Message-ID: <444938.rc2366197023@nixpkgs.nixlore.dev>
In-Reply-To: <444938.patch.44a20050c310@nixpkgs.nixlore.dev>
References: <444938@nixpkgs.nixlore.dev> <444938.patch.44a20050c310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444938#discussion_r2366197023
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-enum/package.nix b/pkgs/by-name/go/go-enum/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-AlJzwJtQaJNqulw9alltwSw8gVEBx58cejlkgXYuOAI=";
> +
> +  meta = with lib; {
> +    description = "An enum generator for go";
> +    homepage = "https://github.com/abice/go-enum";
> +    changelog = "https://github.com/abice/go-enum/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/abice/go-enum/releases/tag/v${finalAttrs.version}";
```
