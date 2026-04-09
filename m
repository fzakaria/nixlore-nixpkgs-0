From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-mcp: init at 3.0.0-beta.10
Date: Thu, 09 Apr 2026 12:01:43 +0000
Message-ID: <491453.rc3057648574@nixpkgs.nixlore.dev>
In-Reply-To: <491453.rc2954148814@nixpkgs.nixlore.dev>
References: <491453@nixpkgs.nixlore.dev> <491453.rc2954148814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491453#discussion_r3057648574
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-mcp/package.nix b/pkgs/by-name/az/azure-mcp/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    license = lib.licenses.mit;
> +    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
> +    platforms = [
> +      "x86_64-linux"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "aarch64-darwin"
> +    ];

Thank you for the review. Fixed with https://github.com/NixOS/nixpkgs/pull/491453#issuecomment-4214038173.
