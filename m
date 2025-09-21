From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thorium-reader: init at 3.2.2
Date: Sun, 21 Sep 2025 00:35:05 +0000
Message-ID: <443639.rc2365881765@nixpkgs.nixlore.dev>
In-Reply-To: <443639.patch.639cede29296@nixpkgs.nixlore.dev>
References: <443639@nixpkgs.nixlore.dev> <443639.patch.639cede29296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443639#discussion_r2365881765
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/th/thorium-reader/package.nix b/pkgs/by-name/th/thorium-reader/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];
> +    mainProgram = "thorium-reader";
> +  };

It is recommended to add `sourceProvenance = with sourceTypes; [ binaryBytecode ];` here if you really want to use the binary source.
