From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stremio-linux-shell: 1.0.0-beta.13 -> 1.0.2
Date: Mon, 29 Jun 2026 21:38:41 +0000
Message-ID: <534711.rc3494852186@nixpkgs.nixlore.dev>
In-Reply-To: <534711.patch.cfe4459f97d8@nixpkgs.nixlore.dev>
References: <534711@nixpkgs.nixlore.dev> <534711.patch.cfe4459f97d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534711#discussion_r3494852186
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stremio-linux-shell/package.nix b/pkgs/by-name/st/stremio-linux-shell/package.nix
> @@ -1,138 +1,106 @@
> [...]
>    '';
>  
> +  # Avoid also wrapping `$out/libexec/stremio/stremio`
> +  dontWrapGApps = true;
> +
>    # Node.js is required to run `server.js`
> -  # Add to `gappsWrapperArgs` to avoid two layers of wrapping.
> +  # Add to `wrapGApp` arguments to avoid two layers of wrapping.

TIL
