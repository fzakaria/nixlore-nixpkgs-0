From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] icey: init at 2.5.1
Date: Tue, 21 Apr 2026 10:56:20 +0000
Message-ID: <504863.rc3116913396@nixpkgs.nixlore.dev>
In-Reply-To: <504863.patch.5b31cb190b60@nixpkgs.nixlore.dev>
References: <504863@nixpkgs.nixlore.dev> <504863.patch.5b31cb190b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504863#discussion_r3116913396
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icey/package.nix b/pkgs/by-name/ic/icey/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    "-DENABLE_NATIVE_ARCH=OFF"
> +    "-DWITH_FFMPEG=ON"
> +    "-DWITH_LIBDATACHANNEL=OFF"
> +    "-DBUILD_MODULE_webrtc=OFF"
> +    "-DWITH_OPENCV=OFF"
> +  ];
> +
> +  doCheck = false;

```suggestion
```
IIRC doCheck is false by default see [docs](https://nixos.org/manual/nixpkgs/unstable/#var-stdenv-doCheck)
