From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreqos: init at 2.2
Date: Thu, 06 Aug 2026 14:39:32 +0000
Message-ID: <549846.rc3729752775@nixpkgs.nixlore.dev>
In-Reply-To: <549846.patch.74ea310f4fe6@nixpkgs.nixlore.dev>
References: <549846@nixpkgs.nixlore.dev> <549846.patch.74ea310f4fe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549846#discussion_r3729752775
X-GitHub-Login: stepbrobd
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

see https://github.com/search?q=repo%3ALibreQoE%2FLibreQoS+Command%3A%3Anew&type=code&p=1
