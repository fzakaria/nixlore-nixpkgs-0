From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreqos: init at 2.2
Date: Sun, 23 Aug 2026 15:25:44 +0000
Message-ID: <549846.rc3838869134@nixpkgs.nixlore.dev>
In-Reply-To: <549846.rc3729752775@nixpkgs.nixlore.dev>
References: <549846@nixpkgs.nixlore.dev> <549846.rc3729752775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549846#discussion_r3838869134
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libreqos/package.nix b/pkgs/by-name/li/libreqos/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +    "lqos_rs"
> +  ];
> +
> +  postPatch = ''
> +    echo 'fn main() { println!("cargo:rustc-env=GIT_HASH=${finalAttrs.src.tag}"); }' > lqosd/build.rs
> +
> +    shopt -s globstar
> +    substituteInPlace **/*.rs \

you cann add this link as a comment to your patch so other maintainers can check for updates
