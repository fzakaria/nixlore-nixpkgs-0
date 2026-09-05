From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hamr: init at 1.1
Date: Sat, 05 Sep 2026 08:12:10 +0000
Message-ID: <557028.rc3939967116@nixpkgs.nixlore.dev>
In-Reply-To: <557028.patch.6ee6b5ad7531@nixpkgs.nixlore.dev>
References: <557028@nixpkgs.nixlore.dev> <557028.patch.6ee6b5ad7531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557028#discussion_r3939967116
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hamr/package.nix b/pkgs/by-name/ha/hamr/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  pname = "hamr";
> +  version = "1.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "p2r3";
> +    repo = "ha.mr";
> +    tag = "v${finalAttrs.version}";
> +    hash = "";

you need to fill this in
