From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lunar: init at 6.9.5
Date: Sat, 08 Nov 2025 22:18:46 +0000
Message-ID: <459834.rc2507300614@nixpkgs.nixlore.dev>
In-Reply-To: <459834.patch.5398de4ce27a@nixpkgs.nixlore.dev>
References: <459834@nixpkgs.nixlore.dev> <459834.patch.5398de4ce27a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459834#discussion_r2507300614
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/lunar/package.nix b/pkgs/by-name/lu/lunar/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Defacto app for controlling monitors";
> +    homepage = "https://lunar.fyi/";
> +    changelog = "https://github.com/alin23/Lunar/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.unfree;

[LICENSE in the repo](https://github.com/alin23/Lunar/blob/master/LICENSE) is MIT
