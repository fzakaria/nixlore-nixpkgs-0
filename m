From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] safeeyes: 2.2.3 -> 3.2.0
Date: Sat, 22 Nov 2025 22:25:35 +0000
Message-ID: <452727.rc2553383978@nixpkgs.nixlore.dev>
In-Reply-To: <452727.rc2441846875@nixpkgs.nixlore.dev>
References: <452727@nixpkgs.nixlore.dev> <452727.rc2441846875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452727#discussion_r2553383978
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/safeeyes/package.nix b/pkgs/by-name/sa/safeeyes/package.nix
> @@ -75,13 +75,23 @@ python3.pkgs.buildPythonApplication rec {
> [...]
>  
> -  meta = with lib; {
> +  meta = {
>      homepage = "http://slgobinath.github.io/SafeEyes";
> -    description = "Protect your eyes from eye strain using this simple and beautiful, yet extensible break reminder. A Free and Open Source Linux alternative to EyeLeo";
> -    license = licenses.gpl3;
> -    platforms = platforms.linux;
> +    description = "Free GNU/Linux alternative to EyeLeo";

Thanks!  Fixed.
