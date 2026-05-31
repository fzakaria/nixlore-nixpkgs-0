From: "GirardR1006" <GirardR1006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariannefont: init at 0-unstable-2021-12-05
Date: Sun, 31 May 2026 17:04:54 +0000
Message-ID: <526013.rc3330606481@nixpkgs.nixlore.dev>
In-Reply-To: <526013.rc3329109091@nixpkgs.nixlore.dev>
References: <526013@nixpkgs.nixlore.dev> <526013.rc3329109091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526013#discussion_r3330606481
X-GitHub-Login: GirardR1006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mariannefont/package.nix b/pkgs/by-name/ma/mariannefont/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://www.info.gouv.fr/marque-de-letat/la-typographie";
> +    description = "Marianne font";
> +    longDescription = ''
> +      Marianne is the official font to be used in French State communication.

Removed `longDescription` and elaborated on `description`.
