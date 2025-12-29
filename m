From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashback: init at 2.30.0
Date: Mon, 29 Dec 2025 23:45:18 +0000
Message-ID: <430102.rc2651949743@nixpkgs.nixlore.dev>
In-Reply-To: <430102.patch.a1513633100f@nixpkgs.nixlore.dev>
References: <430102@nixpkgs.nixlore.dev> <430102.patch.a1513633100f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430102#discussion_r2651949743
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flashback/package.nix b/pkgs/by-name/fl/flashback/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  python3,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +python3.pkgs.buildPythonApplication {
> +  pname = "flashback";
> +  version = "0-unstable-2025-07-27";

they have a tagged version now

https://github.com/cachebag/flashback/releases/tag/v2.30.0
