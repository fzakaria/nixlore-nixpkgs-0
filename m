From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-oidc-login: init at 1.35.2
Date: Mon, 16 Feb 2026 21:10:16 +0000
Message-ID: <487744.rc2814049973@nixpkgs.nixlore.dev>
In-Reply-To: <487744.patch.de74d26b2200@nixpkgs.nixlore.dev>
References: <487744@nixpkgs.nixlore.dev> <487744.patch.de74d26b2200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487744#discussion_r2814049973
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ku/kubectl-oidc-login/package.nix b/pkgs/by-name/ku/kubectl-oidc-login/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +  nix-update-script,
> +  versionCheckHook,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "kubectl-oidc-login";
> +  version = "1.35.2";
> +  binaryName = "kubectl-oidc_login";

```suggestion
```
i don't think we need this here anymore
