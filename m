From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth-devel: 1.19.24 -> 1.19.28
Date: Tue, 29 Sep 2026 11:39:11 +0000
Message-ID: <568190.rc4132956622@nixpkgs.nixlore.dev>
In-Reply-To: <568190.rc4132409076@nixpkgs.nixlore.dev>
References: <568190@nixpkgs.nixlore.dev> <568190.rc4132409076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568190#discussion_r4132956622
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
> @@ -38,31 +59,32 @@ in
> [...]
>          "sha256-Tgp3y120j5nqoBrDo7D9C0FcVO3TH5lf+/SoCjR+ikc=";
>    };
>  
> +  strictDeps = true;
> +  doInstallCheck = true;
> +
> +  nativeInstallCheckInputs = [ versionCheckHook ];
> +  versionCheckProgram = "${placeholder "out"}/bin/wesnothd${suffix}";

The version and help output for wesnothd seems to be more concise at least, so not blocking from my end
