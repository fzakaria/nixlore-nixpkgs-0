From: "Teamofeyy" <Teamofeyy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lookapp: init at 0.6.13
Date: Thu, 20 Aug 2026 07:50:55 +0000
Message-ID: <554287.rc3819628374@nixpkgs.nixlore.dev>
In-Reply-To: <554287.rc3816874992@nixpkgs.nixlore.dev>
References: <554287@nixpkgs.nixlore.dev> <554287.rc3816874992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554287#discussion_r3819628374
X-GitHub-Login: Teamofeyy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lo/lookapp/package.nix b/pkgs/by-name/lo/lookapp/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    changelog = "https://github.com/kunkka19xx/look/releases/tag/v${version}";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.linux;
> +    mainProgram = "lookapp";
> +
> +    maintainers = [
> +      lib.maintainers.Teamofeyy
> +      lib.maintainers.kunkka19xx

I asked him beforehand, and he confirmed that he wants to be listed as a maintainer. They're also planning to work on nix-darwin packaging for Look.
