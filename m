From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.datalab-platform: 1.2.2 -> 1.4.1
Date: Sun, 15 Nov 2026 22:29:21 +0000
Message-ID: <586824.rc4580524945@nixpkgs.nixlore.dev>
In-Reply-To: <586824.rc4579797225@nixpkgs.nixlore.dev>
References: <586824@nixpkgs.nixlore.dev> <586824.rc4579797225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586824#discussion_r4580524945
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalab-platform/default.nix b/pkgs/development/python-modules/datalab-platform/default.nix
> @@ -40,65 +44,74 @@
> [...]
>      sigima
> +    sigimax
>      uvicorn
> +
> +    # test dependencies - required for bin/datalab-tests
> +    pytest
> +    httpx2
> +    pyyaml

I will gate `datalab-tests` behind `fullTestSuite` as well.
