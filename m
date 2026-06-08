From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] licomp-toolkit: init at 0.5.20
Date: Mon, 08 Jun 2026 08:40:32 +0000
Message-ID: <529429.rc3371808678@nixpkgs.nixlore.dev>
In-Reply-To: <529429.patch.e65518d7b343@nixpkgs.nixlore.dev>
References: <529429@nixpkgs.nixlore.dev> <529429.patch.e65518d7b343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529429#discussion_r3371808678
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/foss-flame/default.nix b/pkgs/development/python-modules/foss-flame/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    changelog = "https://github.com/hesa/foss-licenses/releases/tag/${finalAttrs.src.tag}";
> +    mainProgram = "flame";
> +    license = with lib.licenses; [
> +      bsd2
> +      cc-by-40
> +      gpl3Plus
> +    ];
> +    platforms = lib.platforms.all;

```suggestion
```
