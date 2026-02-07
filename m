From: "Trivaris" <Trivaris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Sat, 07 Feb 2026 14:06:13 +0000
Message-ID: <487045.rc2777591621@nixpkgs.nixlore.dev>
In-Reply-To: <487045.rc2766015905@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.rc2766015905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2777591621
X-GitHub-Login: Trivaris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/python.nix b/pkgs/by-name/mi/millennium/python.nix
> @@ -0,0 +1,32 @@
> [...]
> +symlinkJoin {
> +  pname = "millennium-python";
> +  inherit (python) version;
> +  paths = [ python ];
> +
> +  postBuild = ''
> +    mkdir -p $out/lib
> +    ln -s ${python}/lib/libpython3.11.so.1.0 $out/lib/libpython-3.11.8.so

implemented
