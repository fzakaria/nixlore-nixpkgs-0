From: "LordMZTE" <LordMZTE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-nocsd: create package and add mrbananaegg as maintainer
Date: Thu, 19 Feb 2026 15:32:54 +0000
Message-ID: <492094.rc2828555295@nixpkgs.nixlore.dev>
In-Reply-To: <492094.patch.1c578d770487@nixpkgs.nixlore.dev>
References: <492094@nixpkgs.nixlore.dev> <492094.patch.1c578d770487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492094#discussion_r2828555295
X-GitHub-Login: LordMZTE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gt/gtk-nocsd/package.nix b/pkgs/by-name/gt/gtk-nocsd/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      runHook postInstall
> +  '';
> +  meta = {
> +    description = "An LD_PRELOAD library to disable CSD in GTK3/4, LibHandy, and LibAdwaita apps.";
> +    homepage = "https://codeberg.org/MorsMortium/GTK-NoCSD.git";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ mrbananaegg ];
> +    platforms = [

Is only `i686` and `x86_64` supported, no other architectures? This should probably be `lib.platforms.linux`.
