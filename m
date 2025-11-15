From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscap: discover built-in plugins (like SCE)
Date: Sat, 15 Nov 2025 12:02:35 +0000
Message-ID: <461893.rc2529845936@nixpkgs.nixlore.dev>
In-Reply-To: <461893.patch.acdb865b9376@nixpkgs.nixlore.dev>
References: <461893@nixpkgs.nixlore.dev> <461893.patch.acdb865b9376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461893#discussion_r2529845936
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscap/package.nix b/pkgs/by-name/op/openscap/package.nix
> @@ -109,6 +111,7 @@ stdenv.mkDerivation rec {
>    cmakeFlags = [
>      "-DPCRE2_INCLUDE_DIRS=${pcre2.dev}/include"
>      "-DPCRE2_LIBRARIES=${pcre2.out}/lib"
> +    "-DENABLE_SCE=TRUE"

This is the default. We can remove it
