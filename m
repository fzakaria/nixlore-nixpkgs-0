From: "maxmosk" <maxmosk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kreya: init at 1.18.0
Date: Sun, 23 Nov 2025 15:56:30 +0000
Message-ID: <462064.rc2554170736@nixpkgs.nixlore.dev>
In-Reply-To: <462064.rc2553730033@nixpkgs.nixlore.dev>
References: <462064@nixpkgs.nixlore.dev> <462064.rc2553730033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462064#discussion_r2554170736
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kreya/package.nix b/pkgs/by-name/kr/kreya/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  meta = {
> +    description = "Kreya is a GUI client for gRPC and REST APIs";
> +    homepage = "https://kreya.app/";
> +    license = lib.licenses.unfree;
> +    platforms = [ "x86_64-linux" ];
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> +    maintainers = [ ];

Added myself
