From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openthread-border-router: init at 0-unstable-2025-06-12
Date: Thu, 02 Apr 2026 05:26:40 +0000
Message-ID: <502388.rc3025972437@nixpkgs.nixlore.dev>
In-Reply-To: <502388.rc3025417687@nixpkgs.nixlore.dev>
References: <502388@nixpkgs.nixlore.dev> <502388.rc3025417687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502388#discussion_r3025972437
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openthread-border-router/package.nix b/pkgs/by-name/op/openthread-border-router/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +    (lib.cmakeFeature "CMAKE_CXX_STANDARD" "17")
> +  ];
> +
> +  meta = {
> +    description = "Thread border router for POSIX-based platforms";
> +    homepage = "https://github.com/openthread/ot-br-posix";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ mrene ];

Done.
