From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] godot-mcp: init at 0-unstable-2026-01-30
Date: Wed, 18 Mar 2026 07:11:38 +0000
Message-ID: <500941.rc2951380281@nixpkgs.nixlore.dev>
In-Reply-To: <500941.patch.e124f6d65dfe@nixpkgs.nixlore.dev>
References: <500941@nixpkgs.nixlore.dev> <500941.patch.e124f6d65dfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500941#discussion_r2951380281
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/godot-mcp/package.nix b/pkgs/by-name/go/godot-mcp/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  nodePackages,
> +}:
> +
> +buildNpmPackage rec {
> +  pname = "godot-mcp";
> +  version = "0-unstable-2026-01-30";

Upstream has not done a release tag. So I'm keeping this 0. (But it should have been "0.1.1" according to the commit itself.) But then, GitHub will fail to consider that a real tag. It's not. So...
