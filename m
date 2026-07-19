From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] aeroflare: init at 1.11.0
Date: Sun, 19 Jul 2026 22:43:02 +0000
Message-ID: <543567.rc3611492171@nixpkgs.nixlore.dev>
In-Reply-To: <543567.patch.aae71f663dbe@nixpkgs.nixlore.dev>
References: <543567@nixpkgs.nixlore.dev> <543567.patch.aae71f663dbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543567#discussion_r3611492171
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ae/aeroflare/package.nix b/pkgs/by-name/ae/aeroflare/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    description = "OCI-based Nix-Binary-Cache written in Go";
> +    homepage = "https://github.com/itzemoji/aeroflare";
> +    changelog = "https://github.com/itzemoji/aeroflare/blob/${finalAttrs.version}/CHANGELOG.md";
> +    platforms = platforms.unix;
> +    license = licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ itzemoji ];
> +    mainProgram = "aeroflare";
> +  };

```suggestion
  meta = {
    description = "OCI-based Nix-Binary-Cache written in Go";
    homepage = "https://github.com/itzemoji/aeroflare";
    changelog = "https://github.com/itzemoji/aeroflare/blob/${finalAttrs.version}/CHANGELOG.md";
    platforms = lib.platforms.unix;
    license = lib.licenses.gpl3Only;
    maintainers = with lib.maintainers; [ itzemoji ];
    mainProgram = "aeroflare";
  };
```
