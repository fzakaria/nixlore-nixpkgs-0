From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Sun, 03 May 2026 15:04:23 +0000
Message-ID: <507754.rc3178297500@nixpkgs.nixlore.dev>
In-Reply-To: <507754.rc3178292488@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.rc3178292488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3178297500
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,256 @@
> [...]
> +    apple-sdk_26
> +  ];
> +
> +  buildInputs = [
> +    onnxruntime
> +    openssl
> +    gstPlugins
> +  ]

Maybe if you specify where are the GST plugins downwards in the `env` var, this is not needed.
