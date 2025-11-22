From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] home-assistant: 2025.11.2 -> 2025.11.3
Date: Sat, 22 Nov 2025 00:34:34 +0000
Message-ID: <463875.rc2551434623@nixpkgs.nixlore.dev>
In-Reply-To: <463875.patch.0b9349139d18@nixpkgs.nixlore.dev>
References: <463875@nixpkgs.nixlore.dev> <463875.patch.0b9349139d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463875#discussion_r2551434623
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -305,13 +305,13 @@ let
> [...]
> +  hassVersion = "2025.11.3";
>  
>  in
>  python.pkgs.buildPythonApplication rec {
>    pname = "homeassistant";
>    version =
> -    assert (componentPackages.version == hassVersion);
> +    #assert (componentPackages.version == hassVersion);

stray change
