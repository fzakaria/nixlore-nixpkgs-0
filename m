From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btp-cli: init at 2.116.2
Date: Tue, 25 Aug 2026 11:05:43 +0000
Message-ID: <556101.rc3852326419@nixpkgs.nixlore.dev>
In-Reply-To: <556101.patch.8c36fc40b8ea@nixpkgs.nixlore.dev>
References: <556101@nixpkgs.nixlore.dev> <556101.patch.8c36fc40b8ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556101#discussion_r3852326419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bt/btp-cli/package.nix b/pkgs/by-name/bt/btp-cli/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +    };
> +    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
> +    platforms = [
> +      "aarch64-darwin"
> +      "aarch64-linux"
> +      "x86_64-darwin"
> +      "x86_64-linux"
> +    ];

Would be cool if we used lib.attrNames on the source attribute instead.
