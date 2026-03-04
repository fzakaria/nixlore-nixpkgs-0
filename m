From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] commet-chat: init at 0.4.2+hotfix.2
Date: Wed, 04 Mar 2026 21:27:18 +0000
Message-ID: <491888.rc2886216666@nixpkgs.nixlore.dev>
In-Reply-To: <491888.rc2883773734@nixpkgs.nixlore.dev>
References: <491888@nixpkgs.nixlore.dev> <491888.rc2883773734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491888#discussion_r2886216666
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commet-chat/package.nix b/pkgs/by-name/co/commet-chat/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    sha256 = "sha256-lRfymTSfoNUtR5tSUiAptAvrrTwbB8p+SaYQeOevMzA=";
> +  };
> +in
> +flutter341.buildFlutterApplication rec {
> +  pname = "commet-chat";
> +  version = "0.4.0";
> +  # Needed because of the build flag
> +  rev = "c8ea124";

like https://github.com/NixOS/nixpkgs/blob/183feaed4fc5eed537ebf1eb6ca8b5645ec3c4bf/pkgs/by-name/bo/bom/package.nix#L21
