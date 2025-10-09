From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ettercap: 0.8.3.1 -> 0.8.4-unstable-2025-07-16
Date: Thu, 09 Oct 2025 12:33:34 +0000
Message-ID: <450238.rc2416642870@nixpkgs.nixlore.dev>
In-Reply-To: <450238.patch.689802620f08@nixpkgs.nixlore.dev>
References: <450238@nixpkgs.nixlore.dev> <450238.patch.689802620f08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450238#discussion_r2416642870
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/ettercap/package.nix b/pkgs/by-name/et/ettercap/package.nix
> @@ -1,72 +1,68 @@
> [...]
>    ];
>  
>    preConfigure = ''
> -    substituteInPlace CMakeLists.txt --replace /etc \$\{INSTALL_PREFIX\}/etc \
> -                                     --replace /usr \$\{INSTALL_PREFIX\}
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail /etc \$\{INSTALL_PREFIX\}/etc \
> +      --replace-fail /usr \$\{INSTALL_PREFIX\}

Would be nice to upstream this
