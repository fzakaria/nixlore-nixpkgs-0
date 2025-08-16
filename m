From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-plumbing: init at 0.0.3
Date: Sat, 16 Aug 2025 10:22:27 +0000
Message-ID: <434177.rc2280347337@nixpkgs.nixlore.dev>
In-Reply-To: <434177.patch.a8084dbe0233@nixpkgs.nixlore.dev>
References: <434177@nixpkgs.nixlore.dev> <434177.patch.a8084dbe0233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434177#discussion_r2280347337
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-plumbing/package.nix b/pkgs/by-name/ca/cargo-plumbing/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    description = "Proposed plumbing commands for cargo";
> +    homepage = "https://github.com/crate-ci/cargo-plumbing";
> +    changelog = "https://github.com/crate-ci/cargo-plumbing/blob/v${finalAttrs.version}/CHANGELOG.md";
> +    license = with lib.licenses; [
> +      asl20 # or
> +      mit
> +    ];
> +    platforms = lib.platforms.all;

```suggestion
```

Already handled by `buildRustPackage`
