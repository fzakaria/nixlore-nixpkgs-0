From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] paperless-ngx: 2.17.1 -> 2.18.1
Date: Sat, 23 Aug 2025 18:27:04 +0000
Message-ID: <434598.rc2296254244@nixpkgs.nixlore.dev>
In-Reply-To: <434598.rc2296038614@nixpkgs.nixlore.dev>
References: <434598@nixpkgs.nixlore.dev> <434598.rc2296038614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434598#discussion_r2296254244
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/froide/package.nix b/pkgs/by-name/fr/froide/package.nix
> @@ -135,7 +135,7 @@ python.pkgs.buildPythonApplication rec {
>    '';
>  
>    nativeCheckInputs = with python.pkgs; [
> -    (postgresql.withPackages (p: [ p.postgis ]))
> +    (postgresql.withPackages (p: [ p.postgis ])).out

Because I will definitely forget that 😅 https://github.com/NixOS/nixpkgs/pull/436258
