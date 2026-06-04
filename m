From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Thu, 04 Jun 2026 19:46:48 +0000
Message-ID: <504200.rc3358467459@nixpkgs.nixlore.dev>
In-Reply-To: <504200.rc3358403339@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev> <504200.rc3358403339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#discussion_r3358467459
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/bulwark/package.nix b/pkgs/by-name/bu/bulwark/package.nix
> @@ -0,0 +1,87 @@
> [...]
> +buildNpmPackage (finalAttrs: {
> +  pname = "bulwark";
> +  version = "1.7.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "bulwarkmail";
> +    repo = "webmail";
> +    rev = "22da11514b155ef5b8f5445e387b68c90cd2dce8";

> The latest updates concerning e.g. passwordHashFile are not in a release yet.

[Sure are](https://github.com/bulwarkmail/webmail/releases/tag/1.7.3#:~:text=Admin%3A%20passwordHashFile%20in%20admin.json) :D
