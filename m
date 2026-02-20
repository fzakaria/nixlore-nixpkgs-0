From: "Mr-Banana-Egg" <Mr-Banana-Egg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gtk-nocsd: create package and add mrbananaegg as maintainer
Date: Fri, 20 Feb 2026 07:24:31 +0000
Message-ID: <492094.rc2831789512@nixpkgs.nixlore.dev>
In-Reply-To: <492094.rc2828555295@nixpkgs.nixlore.dev>
References: <492094@nixpkgs.nixlore.dev> <492094.rc2828555295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492094#discussion_r2831789512
X-GitHub-Login: Mr-Banana-Egg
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

Yes, I had to test it on first AArch64, and I have confirmed it works.
