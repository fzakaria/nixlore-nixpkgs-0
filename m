From: "lvanasse" <lvanasse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracecompass: init at 11.2.0
Date: Sat, 10 Jan 2026 23:42:59 +0000
Message-ID: <478786.rc2679071827@nixpkgs.nixlore.dev>
In-Reply-To: <478786.rc2679002299@nixpkgs.nixlore.dev>
References: <478786@nixpkgs.nixlore.dev> <478786.rc2679002299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478786#discussion_r2679071827
X-GitHub-Login: lvanasse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/tracecompass/package.nix b/pkgs/by-name/tr/tracecompass/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +      } \
> +      --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH" \
> +      --set-default GDK_BACKEND x11 \
> +      --add-flags "-configuration \$HOME/.tracecompass/${version}/configuration"
> +
> +    mkdir -p $out/share/applications
> +    cp ${desktopItem}/share/applications/* $out/share/applications
> +

Right, that's what the project offers. I'll convert it to make it a PNG. Let me know if that's wrong.
