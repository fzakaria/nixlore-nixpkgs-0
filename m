From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-bin: init at 2.0.1
Date: Tue, 30 Sep 2025 08:56:35 +0000
Message-ID: <447265.rc2390406185@nixpkgs.nixlore.dev>
In-Reply-To: <447265.patch.6ea57741517b@nixpkgs.nixlore.dev>
References: <447265@nixpkgs.nixlore.dev> <447265.patch.6ea57741517b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447265#discussion_r2390406185
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code/package.nix b/pkgs/by-name/cl/claude-code/package.nix
> @@ -1,63 +1,103 @@
> [...]
>        markus1189
> +      mirkolenz
>        omarjatoi
>        xiaoxiangmoe
>      ];
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
>      mainProgram = "claude";
> +    platforms = lib.attrNames platforms;

Keep previous nodejs version claude code if not in darwin-arm64, darwin-x64, linux-arm64 and linux-x64 platform.
