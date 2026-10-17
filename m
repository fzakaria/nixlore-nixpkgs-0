From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nam-shub-of-enki: init at 0-unstable-2026-08-16
Date: Sat, 17 Oct 2026 11:45:58 +0000
Message-ID: <575149.rc4302544286@nixpkgs.nixlore.dev>
In-Reply-To: <575149.rc4302405360@nixpkgs.nixlore.dev>
References: <575149@nixpkgs.nixlore.dev> <575149.rc4302405360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575149#discussion_r4302544286
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nam-shub-of-enki/package.nix b/pkgs/by-name/na/nam-shub-of-enki/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    description = "Bot detection and classification module for Iocaine";
> +    longDescription = ''
> +      This package provides a `nam-shub-of-enki` request handler for use with `pkgs.iocaine`.
> +
> +      On NixOS, this module be used with the following configuration:
> +      ```nix
> +      {
> +        services.iocaine.settings.handler.nam-shub-of-enki.config.path = pkgs.nam-shub-of-enki;

Thank you, fixed.
