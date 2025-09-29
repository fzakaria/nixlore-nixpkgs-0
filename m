From: "TheButlah" <TheButlah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oscgoesbrrr: init at 1.42.0
Date: Mon, 29 Sep 2025 04:41:47 +0000
Message-ID: <447061.rc2386674855@nixpkgs.nixlore.dev>
In-Reply-To: <447061.rc2386655879@nixpkgs.nixlore.dev>
References: <447061@nixpkgs.nixlore.dev> <447061.rc2386655879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447061#discussion_r2386674855
X-GitHub-Login: TheButlah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/oscgoesbrrr/package.nix b/pkgs/by-name/os/oscgoesbrrr/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  fetchFromGitHub,
> +  electron,
> +}:
> +let
> +  version = "1.42.0";
> +  mainProgram = "OscGoesBrrr";
> +in
> +buildNpmPackage {

:heavy_check_mark:
