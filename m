From: "matt1432" <matt1432@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-lsp: init at 0.253.10629
Date: Wed, 17 Dec 2025 15:11:17 +0000
Message-ID: <435169.rc2627453703@nixpkgs.nixlore.dev>
In-Reply-To: <435169.rc2622187977@nixpkgs.nixlore.dev>
References: <435169@nixpkgs.nixlore.dev> <435169.rc2622187977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435169#discussion_r2627453703
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kotlin-lsp/package.nix b/pkgs/by-name/ko/kotlin-lsp/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    mkdir -p $out/lib
> +    mkdir -p $out/native
> +    mkdir -p $out/bin
> +    cp -r lib/* $out/lib
> +    cp -r native/* $out/native
> +    chmod +x kotlin-lsp.sh
> +    cp "kotlin-lsp.sh" "$out/kotlin-lsp.sh"
> +    ln -s $out/kotlin-lsp.sh $out/bin/kotlin-lsp

Without it, kotlin-lsp can't find the lib folder. there might be a better way to fix this though
