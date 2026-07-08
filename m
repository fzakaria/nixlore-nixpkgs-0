From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sneakerweb: init at 1.0.1
Date: Wed, 08 Jul 2026 00:06:45 +0000
Message-ID: <539297.rc3540407099@nixpkgs.nixlore.dev>
In-Reply-To: <539297.rc3538424257@nixpkgs.nixlore.dev>
References: <539297@nixpkgs.nixlore.dev> <539297.rc3538424257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539297#discussion_r3540407099
X-GitHub-Login: applePrincess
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

No, do not use `with lib` #371862
