From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector-blf: init at 2.4.2
Date: Tue, 11 Aug 2026 18:01:45 +0000
Message-ID: <551146.rc3760468903@nixpkgs.nixlore.dev>
In-Reply-To: <551146.patch.5190a5acb04e@nixpkgs.nixlore.dev>
References: <551146@nixpkgs.nixlore.dev> <551146.patch.5190a5acb04e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551146#discussion_r3760468903
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/vector-blf/package.nix b/pkgs/by-name/ve/vector-blf/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    homepage = "https://github.com/Technica-Engineering/vector_blf";
> +    changelog = "https://github.com/Technica-Engineering/vector_blf/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [
> +      AhmedAmr
> +    ];
> +    platforms = with lib.platforms; all;
> +    sourceProvenance = with lib.sourceTypes; [ fromSource ];

```suggestion
    sourceProvenance = lib.sourceTypes.fromSource;
```
