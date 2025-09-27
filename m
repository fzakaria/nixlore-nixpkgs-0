From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bbox: init at 0.6.2; t-rex: drop
Date: Sat, 27 Sep 2025 11:07:06 +0000
Message-ID: <445739.rc2384071133@nixpkgs.nixlore.dev>
In-Reply-To: <445739.patch.3e8164eaac40@nixpkgs.nixlore.dev>
References: <445739@nixpkgs.nixlore.dev> <445739.patch.3e8164eaac40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445739#discussion_r2384071133
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bb/bbox/package.nix b/pkgs/by-name/bb/bbox/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    downloadPage = "https://github.com/bbox-services/bbox/";
> +    changelog = "https://github.com/bbox-services/bbox/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    license = with lib.licenses; [
> +      asl20
> +      # or
> +      mit
> +    ];
> +    maintainers = [ lib.teams.geospatial ];

```suggestion
    teams = [ lib.teams.geospatial ];
```
