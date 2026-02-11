From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pj: init at 1.11.0
Date: Wed, 11 Feb 2026 22:41:36 +0000
Message-ID: <488434.rc2795886464@nixpkgs.nixlore.dev>
In-Reply-To: <488434.patch.71ae0ad107dc@nixpkgs.nixlore.dev>
References: <488434@nixpkgs.nixlore.dev> <488434.patch.71ae0ad107dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488434#discussion_r2795886464
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pj/pj/package.nix b/pkgs/by-name/pj/pj/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    "-X main.version=${finalAttrs.version}"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Fast project directory finder that searches filesystems for git repositories";
> +    homepage = "https://github.com/josephschmitt/pj";

```suggestion
    homepage = "https://github.com/josephschmitt/pj";
    changelog = "https://github.com/josephschmitt/pj/blob/${finalAttrs.src.tag}/CHANGELOG.md";
```
