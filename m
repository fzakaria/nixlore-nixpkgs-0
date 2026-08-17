From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] zenoh: 1.9.0 -> 1.10.0
Date: Mon, 17 Aug 2026 12:03:10 +0000
Message-ID: <553427.rc3796150071@nixpkgs.nixlore.dev>
In-Reply-To: <553427.rc3792748232@nixpkgs.nixlore.dev>
References: <553427@nixpkgs.nixlore.dev> <553427.rc3792748232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553427#discussion_r3796150071
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zenoh/default.nix b/pkgs/development/python-modules/zenoh/default.nix
> @@ -9,21 +9,26 @@
> [...]
> +    hash = "sha256-gCdiJ7FoBa5oHQJJ9Alhl+3Zei2FwYMXOqIaBzN+hh0=";
>    };
>  
> +  preConfigure = ''
> +    substituteInPlace ./pyproject.toml --replace \
> +      'name = "eclipse-zenoh"' 'name = "zenoh"'
> +  '';
> +

I also believe upstream naming is not optimal, yes :/
