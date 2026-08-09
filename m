From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sun, 09 Aug 2026 00:06:30 +0000
Message-ID: <550592.rc3742033083@nixpkgs.nixlore.dev>
In-Reply-To: <550592.rc3741749904@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev> <550592.rc3741749904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#discussion_r3742033083
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/kauth/default.nix b/pkgs/kde/frameworks/kauth/default.nix
> @@ -9,5 +11,11 @@ mkKdeDerivation {
>    # FIXME(later): discuss with upstream
>    patches = [ ./fix-paths.patch ];
>  
> +  excludeDependencies = lib.optionals stdenv.hostPlatform.isDarwin [
> +    "polkit-qt-1"

Yeah that seemed to make it all much nicer
