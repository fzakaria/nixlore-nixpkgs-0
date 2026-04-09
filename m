From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-cli: 0.4.19 -> 0.4.21
Date: Thu, 09 Apr 2026 22:00:10 +0000
Message-ID: <508399.rc3060892506@nixpkgs.nixlore.dev>
In-Reply-To: <508399.rc3060350210@nixpkgs.nixlore.dev>
References: <508399@nixpkgs.nixlore.dev> <508399.rc3060350210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508399#discussion_r3060892506
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/langgraph-cli/default.nix b/pkgs/development/python-modules/langgraph-cli/default.nix
> @@ -40,7 +43,11 @@ buildPythonPackage (finalAttrs: {
>  
>    dependencies = [
>      click
> +    httpx
>      langgraph-sdk
> +    pathspec
> +    python-dotenv
> +    tomli

Thanks for fixing that. No rush on updates, take care of yourself.
