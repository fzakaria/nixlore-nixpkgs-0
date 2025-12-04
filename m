From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ansifilter: use GitLab src
Date: Thu, 04 Dec 2025 08:58:49 +0000
Message-ID: <467425.rc2588137490@nixpkgs.nixlore.dev>
In-Reply-To: <467425.patch.dde11588da01@nixpkgs.nixlore.dev>
References: <467425@nixpkgs.nixlore.dev> <467425.patch.dde11588da01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467425#discussion_r2588137490
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ansifilter/package.nix b/pkgs/by-name/an/ansifilter/package.nix
> @@ -1,47 +1,46 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-jCgucC5mHkDwVtTKP92RBStxpouQCR7PHWkDt0y+9BM=";
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [
> -    boost
> -    lua

https://gitlab.com/saalen/ansifilter/-/blob/master/CMakeLists.txt#L79

Does the upstream expect you to set LUA_LIBRARIES?
