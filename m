From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splash-cli: init at 0.9.5
Date: Sun, 01 Mar 2026 02:46:23 +0000
Message-ID: <434192.rc2868254745@nixpkgs.nixlore.dev>
In-Reply-To: <434192.patch.45195d326c51@nixpkgs.nixlore.dev>
References: <434192@nixpkgs.nixlore.dev> <434192.patch.45195d326c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434192#discussion_r2868254745
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/splash-cli/package.nix b/pkgs/by-name/sp/splash-cli/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  fetchFromGitHub,
> +  versionCheckHook,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "splash-cli";
> +  version = "0.6.4";

[v0.9.5](https://github.com/joshi4/splash/releases/tag/v0.9.5) is out if you wanna bump
