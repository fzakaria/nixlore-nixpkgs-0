From: "malteneuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-oidc-login: init at 1.35.2
Date: Sun, 08 Feb 2026 10:44:03 +0000
Message-ID: <487744.rc2779124351@nixpkgs.nixlore.dev>
In-Reply-To: <487744.rc2778315335@nixpkgs.nixlore.dev>
References: <487744@nixpkgs.nixlore.dev> <487744.rc2778315335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487744#discussion_r2779124351
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-oidc-login/package.nix b/pkgs/by-name/ku/kubectl-oidc-login/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +buildGoModule (finalAttrs: {
> +  pname = "kubectl-oidc-login";
> +  version = "1.35.2";
> +  # Quirk: we have to write "oidc_login" instead of "oidc-login"
> +  # (at least on Mac "aarch64-darwin" and "x86_64_linux"), otherwise calling
> +  # "kubectl oidc-login <subcommand>" fails that it can't find the underlying plugin in $PATH.
> +  binaryName = "kubectl-oidc_login";

Done
