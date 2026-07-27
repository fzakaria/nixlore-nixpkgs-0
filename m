From: "tbaldwin-dev" <tbaldwin-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimega: init at 3.0.1
Date: Mon, 27 Jul 2026 23:17:44 +0000
Message-ID: <544060.rc3661589914@nixpkgs.nixlore.dev>
In-Reply-To: <544060.rc3654335718@nixpkgs.nixlore.dev>
References: <544060@nixpkgs.nixlore.dev> <544060.rc3654335718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544060#discussion_r3661589914
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/minimega/default.nix b/pkgs/development/python-modules/minimega/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Python bindings for minimega";
> +    homepage = "https://www.sandia.gov/minimega/";
> +    changelog = "https://github.com/sandia-minimega/minimega/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.gpl3;
> +    platforms = lib.platforms.unix;

Minimega supports other unix-like platforms such as OpenBSD. `unix` is correct here.
