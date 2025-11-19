From: "YongDo-Hyun" <YongDo-Hyun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Add ProjT Launcher
Date: Wed, 19 Nov 2025 18:15:38 +0000
Message-ID: <463237.rc2543088096@nixpkgs.nixlore.dev>
In-Reply-To: <463237.rc2542990324@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev> <463237.rc2542990324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237#discussion_r2543088096
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix b/pkgs/by-name/pr/projtlauncher-unwrapped/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    '';
> +    homepage = "https://projtlauncher.yongdohyun.org.tr/";
> +    changelog = "https://github.com/Project-Tick/ProjT-Launcher/releases/tag/${finalAttrs.version}";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [
> +      minion3665
> +      Scrumplex
> +      getchoo

I apologize for the oversight. It was entirely my mistake to add extra maintainers to the list, as the meta.maintainers field should only contain the individuals who actively maintain the package, which in this case is you.

Please accept my apologies for the confusion caused by adding names that were not part of your original submission. I should have strictly adhered to the information you provided.
