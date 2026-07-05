From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xeus-cpp: init at 0.10.0
Date: Sun, 05 Jul 2026 10:13:26 +0000
Message-ID: <537184.rc3524678099@nixpkgs.nixlore.dev>
In-Reply-To: <537184.rc3520851270@nixpkgs.nixlore.dev>
References: <537184@nixpkgs.nixlore.dev> <537184.rc3520851270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537184#discussion_r3524678099
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jupyter-kernels/xeus-cpp/xeus-cpp.nix b/pkgs/applications/editors/jupyter-kernels/xeus-cpp/xeus-cpp.nix
> @@ -0,0 +1,182 @@
> [...]
> +    zeromq
> +    openssl
> +    libuuid
> +    curl
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "XEUS_CPP_BUILD_TESTS" false)

Just enabled the tests!
