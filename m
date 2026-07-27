From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrus: update dependencies, set mainProgram, add pillow-jxl-plugin
Date: Mon, 27 Jul 2026 18:09:20 +0000
Message-ID: <543307.rc3659750975@nixpkgs.nixlore.dev>
In-Reply-To: <543307.rc3654424059@nixpkgs.nixlore.dev>
References: <543307@nixpkgs.nixlore.dev> <543307.rc3654424059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543307#discussion_r3659750975
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow-jxl-plugin/default.nix b/pkgs/development/python-modules/pillow-jxl-plugin/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    owner = "Isotr0py";
> +    repo = "pillow-jpegxl-plugin";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-S9Im6b8zHeGi5TWpInUngKbjs/QA4bdgp1vc21B33ss=";
> +  };
> +
> +  postPatch = ''
> +    ln -s '${./Cargo.lock}' Cargo.lock

This is not a *Rust* library though.
