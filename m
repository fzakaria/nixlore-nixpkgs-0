From: "ZenIsBestWolf" <ZenIsBestWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] baballonia: init at 1.1.0.8
Date: Sun, 09 Nov 2025 05:54:55 +0000
Message-ID: <459868.rc2507621630@nixpkgs.nixlore.dev>
In-Reply-To: <459868.rc2507588818@nixpkgs.nixlore.dev>
References: <459868@nixpkgs.nixlore.dev> <459868.rc2507588818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459868#discussion_r2507621630
X-GitHub-Login: ZenIsBestWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/baballonia/package.nix b/pkgs/by-name/ba/baballonia/package.nix
> @@ -0,0 +1,105 @@
> [...]
> +  ];
> +in
> +buildDotnetModule (finalAttrs: {
> +  version = "1.1.0.8";
> +  pname = "baballonia";
> +
> +  patches = [
> +    # Disable automatic updates

This was required by the formatter.
