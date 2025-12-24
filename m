From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python313Packages.qtile{,-extras}: 0.34.0 -> 0.34.1
Date: Wed, 24 Dec 2025 20:02:19 +0000
Message-ID: <470821.rc2646214714@nixpkgs.nixlore.dev>
In-Reply-To: <470821.rc2645019030@nixpkgs.nixlore.dev>
References: <470821@nixpkgs.nixlore.dev> <470821.rc2645019030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470821#discussion_r2646214714
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
> @@ -23,16 +24,24 @@
> [...]
>      tag = "v${version}";
> -    hash = "sha256-hDbNp9izcv8oaLkBbyjsY7vWZpC3vbuMlXi14cMOC3M=";
> +    hash = "sha256-CtmTZmUQlqkDPd++n3fPbRB4z1NA4ZxnmIR84IjsURw=";
>    };
>  
> +  patches = [
> +    # Apply new signature of eval funciton in tests
> +    (fetchpatch2 {

moved to simple fetchpatch
