From: "twicefoldampersands" <twicefoldampersands@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qss-m: init at 1.6.5
Date: Sun, 15 Mar 2026 20:39:51 +0000
Message-ID: <497090.rc2937320931@nixpkgs.nixlore.dev>
In-Reply-To: <497090.rc2937312877@nixpkgs.nixlore.dev>
References: <497090@nixpkgs.nixlore.dev> <497090.rc2937312877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497090#discussion_r2937320931
X-GitHub-Login: twicefoldampersands
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qs/qss-m/package.nix b/pkgs/by-name/qs/qss-m/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  postInstall = ''
> +    install -D ../Misc/QuakeSpasm_512.png "$out/share/icons/hicolor/512x512/apps/qss-m.png"
> +  '';
> +

Resolved and squashed into the init commit, thank you for pointing this out.
