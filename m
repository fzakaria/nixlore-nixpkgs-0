From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Thu, 12 Nov 2026 14:41:24 +0000
Message-ID: <586824.rc4551897119@nixpkgs.nixlore.dev>
In-Reply-To: <586824.rc4551710743@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.rc4551710743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4551897119
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalab-capsule/default.nix b/pkgs/development/python-modules/datalab-capsule/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +      fastapi
> +      uvicorn
> +    ];
> +    test = [
> +      h5py
> +      httpx
> +      numpy
> +    ];

Thanks, I have moved them into `nativeCheckInputs`.
