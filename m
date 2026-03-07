From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] colloid-cursors: init at 2025-07-19
Date: Sat, 07 Mar 2026 06:28:36 +0000
Message-ID: <487168.rc2899108871@nixpkgs.nixlore.dev>
In-Reply-To: <487168.patch.819c818085af@nixpkgs.nixlore.dev>
References: <487168@nixpkgs.nixlore.dev> <487168.patch.819c818085af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487168#discussion_r2899108871
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/colloid-cursors/package.nix b/pkgs/by-name/co/colloid-cursors/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  passthru.updateScript = gitUpdater { };
> +
> +  meta = {
> +    description = "Colloid cursor theme";
> +    homepage = "https://github.com/vinceliuice/Colloid-icon-theme/tree/main/cursors#readme";
> +    license = lib.licenses.gpl3Only;
> +    platforms = lib.platforms.unix;

Does the package have prebuilt binaries?  If not, use `lib.platforms.all`.
