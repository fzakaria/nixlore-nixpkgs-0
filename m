From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-authenticator: init at 1.0.0
Date: Sun, 03 Aug 2025 18:35:55 +0000
Message-ID: <429909.rc2250088049@nixpkgs.nixlore.dev>
In-Reply-To: <429909.rc2246767698@nixpkgs.nixlore.dev>
References: <429909@nixpkgs.nixlore.dev> <429909.rc2246767698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429909#discussion_r2250088049
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-authenticator/package.nix b/pkgs/by-name/pr/proton-authenticator/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    description = "Two-factor authentication manager with optional sync";
> +    homepage = "https://proton.me/authenticator";
> +    license = lib.licenses.gpl3Plus;

The code for common libraries as well as Android & iOS apps is available here under GPL 3.0:
https://github.com/protonpass/proton-pass-common/tree/main
https://github.com/protonpass/android-authenticator
https://github.com/protonpass/ios-authenticator

What's missing is the Tauri wrapper for the desktop app, however.
To be on the safe side I marked it as unfree for now.
