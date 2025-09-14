From: "ThanePatrol" <ThanePatrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.scancode-toolkit: pre-generate index file
Date: Sun, 14 Sep 2025 03:30:55 +0000
Message-ID: <442675.rc2347099258@nixpkgs.nixlore.dev>
In-Reply-To: <442675.patch.869c176220a1@nixpkgs.nixlore.dev>
References: <442675@nixpkgs.nixlore.dev> <442675.patch.869c176220a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442675#discussion_r2347099258
X-GitHub-Login: ThanePatrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scancode-toolkit/default.nix b/pkgs/development/python-modules/scancode-toolkit/default.nix
> @@ -130,12 +131,15 @@ buildPythonPackage rec {
> [...]
>  
> +  nativeBuildInputs = [
> +    writableTmpDirAsHomeHook
> +  ];
> +
>    nativeCheckInputs = [ pytestCheckHook ];
>  
>    # Importing scancode needs a writeable home, and preCheck happens in between

I can see you've deleted these comments in another commit but for ease of review, please delete comments in the same commit that is logically related to code removal
