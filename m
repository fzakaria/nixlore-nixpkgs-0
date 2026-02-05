From: "janhencic" <janhencic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remark42: init at 1.15.0
Date: Thu, 05 Feb 2026 13:47:27 +0000
Message-ID: <483661.rc2769272126@nixpkgs.nixlore.dev>
In-Reply-To: <483661.rc2766391395@nixpkgs.nixlore.dev>
References: <483661@nixpkgs.nixlore.dev> <483661.rc2766391395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483661#discussion_r2769272126
X-GitHub-Login: janhencic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remark42/package.nix b/pkgs/by-name/re/remark42/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +    "-X"
> +    "main.revision=v${version}"
> +  ];
> +
> +  postInstall = ''
> +    if [ -e "$out/bin/app" ] && [ ! -e "$out/bin/remark42" ]; then
> +      mv "$out/bin/app" "$out/bin/remark42"
> +    fi

Removed in https://github.com/NixOS/nixpkgs/pull/483661/changes/c86318e0332429ba29d38fc3d282ce29611cef2e.
