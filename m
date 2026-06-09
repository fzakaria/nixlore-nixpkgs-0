From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyberia: init at 0.2.8
Date: Tue, 09 Jun 2026 21:13:16 +0000
Message-ID: <515090.rc3383885079@nixpkgs.nixlore.dev>
In-Reply-To: <515090.patch.58e98d739dc1@nixpkgs.nixlore.dev>
References: <515090@nixpkgs.nixlore.dev> <515090.patch.58e98d739dc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515090#discussion_r3383885079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cy/cyberia/package.nix b/pkgs/by-name/cy/cyberia/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "cyberia";
> +  version = "0.2.7";
> +
> +  __structuredAttrs = true;
> +
> +  src = fetchgit {

That is a Forgejo or Gitea. Please use the specific fetchers for the right forge.
