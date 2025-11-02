From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manticoresearch: 6.2.12 -> 15.1.0, add columnar
Date: Sun, 02 Nov 2025 02:14:50 +0000
Message-ID: <451922.rc2484100106@nixpkgs.nixlore.dev>
In-Reply-To: <451922.patch.82e93700b933@nixpkgs.nixlore.dev>
References: <451922@nixpkgs.nixlore.dev> <451922.patch.82e93700b933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451922#discussion_r2484100106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/manticoresearch/columnar.nix b/pkgs/by-name/ma/manticoresearch/columnar.nix
> @@ -0,0 +1,160 @@
> [...]
> +      hash = "sha256-O9nqgsZKT+q9dHdh2RahF1U8KXCmDp0ld7hNvVREM8k=";
> +    };
> +    nativeBuildInputs = [
> +      cmake
> +      pkg-config
> +    ];
> +    buildInputs = [ simde ];
> +    cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.5" ];

This should be patched instead, so that when it is not longer necessary, it can be easily removed
