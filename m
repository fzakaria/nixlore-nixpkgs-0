From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-authenticator: init at 1.0.0
Date: Fri, 01 Aug 2025 02:46:54 +0000
Message-ID: <429909.rc2246767698@nixpkgs.nixlore.dev>
In-Reply-To: <429909.patch.88ec70018bd1@nixpkgs.nixlore.dev>
References: <429909@nixpkgs.nixlore.dev> <429909.patch.88ec70018bd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429909#discussion_r2246767698
X-GitHub-Login: Aleksanaa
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

Where is the source code and license?
