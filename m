From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Mon, 04 May 2026 17:39:06 +0000
Message-ID: <507754.rc3183343506@nixpkgs.nixlore.dev>
In-Reply-To: <507754.rc3181638564@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev> <507754.rc3181638564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#discussion_r3183343506
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/handy/package.nix b/pkgs/by-name/ha/handy/package.nix
> @@ -0,0 +1,265 @@
> [...]
> +    libx11
> +  ];
> +
> +  env = {
> +    ORT_LIB_LOCATION = "${onnxruntime}/lib";
> +    ORT_PREFER_DYNAMIC_LINK = "1";
> +    # Normally GST plugins will live in their own folder. This conjoins them into one as the application expects.
> +    GST_PLUGIN_SYSTEM_PATH_1_0 = lib.optionalString stdenv.hostPlatform.isLinux (

Yes and yes!
