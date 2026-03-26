From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirpstack-gateway-mesh: init at 4.1.3
Date: Thu, 26 Mar 2026 14:33:02 +0000
Message-ID: <501582.rc2995401862@nixpkgs.nixlore.dev>
In-Reply-To: <501582.rc2993196272@nixpkgs.nixlore.dev>
References: <501582@nixpkgs.nixlore.dev> <501582.rc2993196272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501582#discussion_r2995401862
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-gateway-mesh/package.nix b/pkgs/by-name/ch/chirpstack-gateway-mesh/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +
> +  doInstallCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {

Thanks, addressed in 0a8686a247b3
