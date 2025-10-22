From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bentopdf: init at 1.11.2, nixos/bentopdf: init
Date: Wed, 22 Oct 2025 07:37:05 +0000
Message-ID: <454213.rc2450715827@nixpkgs.nixlore.dev>
In-Reply-To: <454213.rc2450664384@nixpkgs.nixlore.dev>
References: <454213@nixpkgs.nixlore.dev> <454213.rc2450664384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454213#discussion_r2450715827
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bentopdf/package.nix b/pkgs/by-name/be/bentopdf/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru = {
> +    # The "simple" variant contains the same functionality,
> +    # but without any branding/marketing.
> +    simple =

ofborg and nixpkgs-update-bot will build attribute under passhthru.tests
