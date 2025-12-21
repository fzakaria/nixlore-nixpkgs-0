From: "maxmosk" <maxmosk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torrserver: init at 141
Date: Sun, 21 Dec 2025 16:23:47 +0000
Message-ID: <472989.rc2637940230@nixpkgs.nixlore.dev>
In-Reply-To: <472989.patch.b1bb741aead4@nixpkgs.nixlore.dev>
References: <472989@nixpkgs.nixlore.dev> <472989.patch.b1bb741aead4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472989#discussion_r2637940230
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/torrserver/package.nix b/pkgs/by-name/to/torrserver/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +      --set PATH ${lib.makeBinPath [ ffmpeg ]}
> +  '';
> +
> +  meta = {
> +    description = "Simple and powerful tool for streaming torrents";
> +    mainProgram = "torrserver";
> +    homepage = "https://github.com/YouROK/TorrServer";
> +    license = lib.licenses.gpl3;

`gpl3` is deprecated, use `gpl3Only` or `gpl3Plus` instead.
