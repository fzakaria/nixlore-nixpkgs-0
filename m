From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kb-python: init at 0.30.1
Date: Thu, 28 Aug 2025 20:38:58 +0000
Message-ID: <438016.rc2308494693@nixpkgs.nixlore.dev>
In-Reply-To: <438016.patch.6d1408124701@nixpkgs.nixlore.dev>
References: <438016@nixpkgs.nixlore.dev> <438016.patch.6d1408124701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438016#discussion_r2308494693
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kb/kb-python/package.nix b/pkgs/by-name/kb/kb-python/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  python3,
> +  fetchFromGitHub,
> +  kallisto,
> +  bustools,
> +  nix-update-script,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

We want to use `python3Packages` instead of `python3.pkgs` for better cross platform compatibility
