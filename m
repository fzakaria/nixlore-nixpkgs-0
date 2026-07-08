From: "Munksgaard" <Munksgaard@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sneakerweb: init at 1.0.1
Date: Wed, 08 Jul 2026 04:36:16 +0000
Message-ID: <539297.rc3541229524@nixpkgs.nixlore.dev>
In-Reply-To: <539297.rc3538424257@nixpkgs.nixlore.dev>
References: <539297@nixpkgs.nixlore.dev> <539297.rc3538424257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539297#discussion_r3541229524
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/sneakerweb/package.nix b/pkgs/by-name/sn/sneakerweb/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-6miju3dsKTHlyt+YMJEIP+Ygpm/wQGW4EVCe7iwOi08=";
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  doInstallCheck = true;
> +
> +  meta = with stdenv.lib; {

Oh, I see. I've removed `with lib` now. Thanks for the review :)
