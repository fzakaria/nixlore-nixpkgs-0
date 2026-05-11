From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] macaulay2: init at 1.25.11
Date: Mon, 11 May 2026 22:27:19 +0000
Message-ID: <514876.rc3222534939@nixpkgs.nixlore.dev>
In-Reply-To: <514876.rc3222371411@nixpkgs.nixlore.dev>
References: <514876@nixpkgs.nixlore.dev> <514876.rc3222371411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514876#discussion_r3222534939
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cohomcalg/package.nix b/pkgs/by-name/co/cohomcalg/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  lib,
> +  stdenv,
> +
> +  versionCheckHook,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "cohomcalg";
> +  version = "0.32";

Whoops I missed that. I'd say the easiest thing would be to just fetch this one commit: https://github.com/BenjaminJurke/cohomCalg/commit/865f0f7cc4bcafd5d999adfd06fda14deb521c06
