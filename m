From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] repath-studio: init at 0.4.12
Date: Tue, 27 Jan 2026 14:20:25 +0000
Message-ID: <483031.rc2732240726@nixpkgs.nixlore.dev>
In-Reply-To: <483031.patch.ea1be5324674@nixpkgs.nixlore.dev>
References: <483031@nixpkgs.nixlore.dev> <483031.patch.ea1be5324674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483031#discussion_r2732240726
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/repath-studio/package.nix b/pkgs/by-name/re/repath-studio/package.nix
> @@ -0,0 +1,205 @@
> [...]
> +      categories = [ "Graphics" ];
> +    })
> +  ];
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = {
> +    changelog = "https://github.com/repath-studio/repath-studio/blob/v${finalAttrs.version}/CHANGELOG.md";

```suggestion
    changelog = "https://github.com/repath-studio/repath-studio/blob/${finalAttrs.src.rev}/CHANGELOG.md";
```
