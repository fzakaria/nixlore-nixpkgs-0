From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] account-utils: init at 1.3.0, nixos/account-utils: init
Date: Tue, 30 Dec 2025 17:16:25 +0000
Message-ID: <453557.rc2653482422@nixpkgs.nixlore.dev>
In-Reply-To: <453557.patch.ad462fc106b0@nixpkgs.nixlore.dev>
References: <453557@nixpkgs.nixlore.dev> <453557.patch.ad462fc106b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453557#discussion_r2653482422
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/pam.nix b/nixos/modules/security/pam.nix
> @@ -1178,7 +1178,8 @@ let
>                {
>                  name = "unix";
>                  control = "sufficient";
> -                modulePath = "${package}/lib/security/pam_unix.so";
> +                modulePath = config.security.pam.pam_unixModulePath;
> +

(stray whitespace)
