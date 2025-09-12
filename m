From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mayo: init at 0.9.0
Date: Fri, 12 Sep 2025 07:56:05 +0000
Message-ID: <442185.rc2343336154@nixpkgs.nixlore.dev>
In-Reply-To: <442185.patch.d6686eb7c4b7@nixpkgs.nixlore.dev>
References: <442185@nixpkgs.nixlore.dev> <442185.patch.d6686eb7c4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442185#discussion_r2343336154
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mayo/package.nix b/pkgs/by-name/ma/mayo/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  meta = {
> +    description = "3D CAD viewer and converter based on Qt + OpenCascade";
> +    mainProgram = "mayo";
> +    changelog = "https://github.com/fougue/mayo/releases/tag/v${finalAttrs.version}";
> +    homepage = "https://github.com/fougue/mayo";
> +    maintainers = [ lib.maintainers.gigahawk ];
> +    platforms = with lib.platforms; linux ++ darwin ++ windows;

```suggestion
    platforms = with lib.platforms; linux ++ darwin;
```
