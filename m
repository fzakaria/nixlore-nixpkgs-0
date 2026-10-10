From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grimmory,nixos/grimmory: init at 3.5.0, init module
Date: Sat, 10 Oct 2026 00:26:25 +0000
Message-ID: <549682.rc4235615394@nixpkgs.nixlore.dev>
In-Reply-To: <549682.rc4233970405@nixpkgs.nixlore.dev>
References: <549682@nixpkgs.nixlore.dev> <549682.rc4233970405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549682#discussion_r4235615394
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grimmory/package.nix b/pkgs/by-name/gr/grimmory/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +    license = lib.licenses.agpl3Only;
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +    ];
> +  };
> +
> +  grimmory-frontend = stdenv.mkDerivation (finalAttrs: {

I agree, this is a much cleaner approach, I will follow the same with grimmory.
