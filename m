From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: 2.11.0 -> 2.12.0
Date: Sat, 28 Mar 2026 21:17:45 +0000
Message-ID: <504380.rc3005336797@nixpkgs.nixlore.dev>
In-Reply-To: <504380.patch.7a59db93c5fc@nixpkgs.nixlore.dev>
References: <504380@nixpkgs.nixlore.dev> <504380.patch.7a59db93c5fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504380#discussion_r3005336797
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -26,15 +26,15 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "wjakob";
>      repo = "nanobind";
>      tag = "v${finalAttrs.version}";
>      fetchSubmodules = true;
> -    hash = "sha256-IsR3e6eWKXFtOXq8iZLpXgwrjXVqNnHtuiKdIbTsDlc=";
> +    hash = "";

You forgot to update the hash ;)
