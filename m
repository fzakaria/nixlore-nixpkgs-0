From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake-format: migrate to by-name
Date: Wed, 03 Dec 2025 23:24:05 +0000
Message-ID: <467640.rc2586918169@nixpkgs.nixlore.dev>
In-Reply-To: <467640.rc2586912737@nixpkgs.nixlore.dev>
References: <467640@nixpkgs.nixlore.dev> <467640.rc2586912737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467640#discussion_r2586918169
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake-format/package.nix b/pkgs/by-name/cm/cmake-format/package.nix
> @@ -34,12 +27,11 @@ buildPythonApplication rec {
> [...]
> +  meta = {
>      description = "Source code formatter for cmake listfiles";
>      homepage = "https://github.com/cheshirekow/cmake_format";
> -    license = licenses.gpl3;
> -    maintainers = [ maintainers.tobim ];
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ tobim ];
>      mainProgram = "cmake-format";

platforms.all is default
