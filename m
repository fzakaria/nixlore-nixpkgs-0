From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracecompass: init at 11.2.0
Date: Sat, 10 Jan 2026 21:37:33 +0000
Message-ID: <478786.rc2679003326@nixpkgs.nixlore.dev>
In-Reply-To: <478786.patch.2697b466c21b@nixpkgs.nixlore.dev>
References: <478786@nixpkgs.nixlore.dev> <478786.patch.2697b466c21b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478786#discussion_r2679003326
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracecompass/package.nix b/pkgs/by-name/tr/tracecompass/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +          libXtst
> +          webkitgtk_4_1
> +          zlib
> +        ]
> +      } \
> +      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
> +      --set-default GDK_BACKEND x11 \
> +      --add-flags "-configuration \$HOME/.tracecompass/${version}/configuration"

Be careful with variable substitution
