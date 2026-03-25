From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Wed, 25 Mar 2026 22:27:13 +0000
Message-ID: <503470.rc2991430580@nixpkgs.nixlore.dev>
In-Reply-To: <503470.rc2990831114@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev> <503470.rc2990831114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470#discussion_r2991430580
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix b/pkgs/by-name/mu/mullvad-browser-unwrapped/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +      inherit mullvadbrowser-assets;
> +    };
> +
> +    meta = {
> +      description = "Privacy-focused browser made in collaboration between The Tor Project and Mullvad";
> +      homepage = "https://mullvad.net/browser";
> +      mainProgram = "mullvad-browser";
> +      maintainers = with lib.maintainers; [

Yes, since it's a rewrite we need you to be notified of any future bugs or updates to your code.
