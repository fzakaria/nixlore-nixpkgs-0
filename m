From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] togo: init at 1.1.0
Date: Sun, 01 Mar 2026 02:29:13 +0000
Message-ID: <433911.rc2868236063@nixpkgs.nixlore.dev>
In-Reply-To: <433911.patch.94824f6c52f3@nixpkgs.nixlore.dev>
References: <433911@nixpkgs.nixlore.dev> <433911.patch.94824f6c52f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433911#discussion_r2868236063
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/togo/package.nix b/pkgs/by-name/to/togo/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  buildGoModule,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +buildGoModule (finalAttrs: {
> +  pname = "togo";
> +  version = "1.0.5";

[v1.1.0](https://github.com/prime-run/togo/releases/tag/v1.1.0) is out if you wanna bump
