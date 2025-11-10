From: "vog" <vog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginxModules.acme: init at 0.4.1
Date: Mon, 10 Nov 2025 17:54:02 +0000
Message-ID: <433676.rc2511460598@nixpkgs.nixlore.dev>
In-Reply-To: <433676.r3444465058@nixpkgs.nixlore.dev>
References: <433676@nixpkgs.nixlore.dev> <433676.r3444465058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433676#discussion_r2511460598
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -66,6 +70,61 @@ in
> [...]
> +        #rustPlatform.cargoSetupHook
> +        #rustPlatform.maturinBuildHook
> +        rustc
> +        pkg-config
> +      ];
> +
> +      meta = with lib; {
> +        description = "An NGINX module with the implementation of the automatic certificate management (ACMEv2) protocol";

I'd propose to shorten this to "Implementation of the automatic ...", to be consistent with the other Nginx modules (which also don't mention the fact that they are a Nginx module in their description)
