From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emerge: 2.8.9 -> 3.0.8
Date: Thu, 03 Dec 2026 08:02:37 +0000
Message-ID: <589464.rc4781602511@nixpkgs.nixlore.dev>
In-Reply-To: <589464.rc4771086005@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev> <589464.rc4771086005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464#discussion_r4781602511
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emerge-aasds/default.nix b/pkgs/development/python-modules/emerge-aasds/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  buildInputs = [
> +    apple-sdk_26
> +  ];

It is needed, errors with `(an SDK for macOS 15.5 or newer is required)` with default.
