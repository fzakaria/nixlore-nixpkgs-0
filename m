From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] levin: init at 0.0.3
Date: Sat, 28 Mar 2026 05:01:18 +0000
Message-ID: <504286.rc3004200105@nixpkgs.nixlore.dev>
In-Reply-To: <504286.patch.d6b5082092d2@nixpkgs.nixlore.dev>
References: <504286@nixpkgs.nixlore.dev> <504286.patch.d6b5082092d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504286#discussion_r3004200105
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/levin/package.nix b/pkgs/by-name/le/levin/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Levin is the easiest way to support Anna's Archive and spread human knowledge";
> +    homepage = "https://github.com/bjesus/levin";
> +    changelog = "https://github.com/bjesus/levin/releases/tag/${finalAttrs.src.tag}";
> +    maintainers = with lib.maintainers; [ chillcicada ];
> +    platforms = lib.platforms.linux;

it's buildable for Mac too
```suggestion
    platforms = lib.platforms.linux + lib.platforms.darwin;
```
