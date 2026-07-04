From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] explo: init at 1.1.2
Date: Sat, 04 Jul 2026 09:55:00 +0000
Message-ID: <538104.rc3522957875@nixpkgs.nixlore.dev>
In-Reply-To: <538104.patch.26d352eb69d9@nixpkgs.nixlore.dev>
References: <538104@nixpkgs.nixlore.dev> <538104.patch.26d352eb69d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538104#discussion_r3522957875
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/explo/package.nix b/pkgs/by-name/ex/explo/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +      "webui"
> +    ];
> +  };
> +
> +  meta = {
> +    description = "Spotify's \"Discover Weekly\" for self-hosted music systems";
> +    homepage = "https://github.com/LumePart/Explo/";
> +    changelog = "https://github.com/${finalAttrs.src.owner}/${finalAttrs.src.repo}/releases/tag/${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/LumePart/Explo/releases/tag/${finalAttrs.src.tag}";
```
That is just hard to click on for reviwers
