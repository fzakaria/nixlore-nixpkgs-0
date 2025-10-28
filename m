From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julefmt: init at 0.0.0-unstable-2025-09-08
Date: Tue, 28 Oct 2025 20:17:35 +0000
Message-ID: <456545.rc2470919347@nixpkgs.nixlore.dev>
In-Reply-To: <456545.patch.31ccfff9593d@nixpkgs.nixlore.dev>
References: <456545@nixpkgs.nixlore.dev> <456545.patch.31ccfff9593d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456545#discussion_r2470919347
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ju/julefmt/package.nix b/pkgs/by-name/ju/julefmt/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  julec,
> +  clangStdenv,
> +  fetchFromGitHub,
> +}:
> +
> +clangStdenv.mkDerivation (finalAttrs: {
> +  pname = "julefmt";
> +  version = "unstable-2025-09-08";

Version [has to start with a number](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning).
