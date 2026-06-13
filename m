From: "misogihagi" <misogihagi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghasec: init at 0.15.0
Date: Sat, 13 Jun 2026 02:19:51 +0000
Message-ID: <515502.rc3407184284@nixpkgs.nixlore.dev>
In-Reply-To: <515502.rc3231695585@nixpkgs.nixlore.dev>
References: <515502@nixpkgs.nixlore.dev> <515502.rc3231695585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515502#discussion_r3407184284
X-GitHub-Login: misogihagi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/ghasec/package.nix b/pkgs/by-name/gh/ghasec/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  installShellFiles,
> +  versionCheckHook,
> +}:
> +buildGoModule (finalAttrs: {
> +  pname = "ghasec";
> +  version = "0.11.2";

Done! It’s now updated to the latest version.
