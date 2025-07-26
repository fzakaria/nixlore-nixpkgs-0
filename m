From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jerryscript: init at 3.0.0
Date: Sat, 26 Jul 2025 09:19:12 +0000
Message-ID: <428456.rc2232821342@nixpkgs.nixlore.dev>
In-Reply-To: <428456.patch.e2ce8a39872e@nixpkgs.nixlore.dev>
References: <428456@nixpkgs.nixlore.dev> <428456.patch.e2ce8a39872e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428456#discussion_r2232821342
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/je/jerryscript/package.nix b/pkgs/by-name/je/jerryscript/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +      package = finalAttrs.finalPackage;
> +      versionCheck = true;
> +    };
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "Lightweight JavaScript engine for resource-constrained devices.";

```suggestion
    description = "Lightweight JavaScript engine for resource-constrained devices";
```
