From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser{,-bin}: rename old pkg, build from source
Date: Wed, 25 Mar 2026 22:20:24 +0000
Message-ID: <503470.rc2991405541@nixpkgs.nixlore.dev>
In-Reply-To: <503470.rc2990831114@nixpkgs.nixlore.dev>
References: <503470@nixpkgs.nixlore.dev> <503470.rc2990831114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503470#discussion_r2991405541
X-GitHub-Login: Mynacol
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

So far, I haven't. But as this is a rewrite, I surely can add myself and hopefully don't alienate any existing maintainer :)
