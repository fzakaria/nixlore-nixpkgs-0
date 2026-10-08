From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{bioutils,biocommons-seqrepo,hgvs,ga4gh,refgen-detector}: init
Date: Thu, 08 Oct 2026 12:43:43 +0000
Message-ID: <564215.rc4219062530@nixpkgs.nixlore.dev>
In-Reply-To: <564215.patch.dce99dc62f94@nixpkgs.nixlore.dev>
References: <564215@nixpkgs.nixlore.dev> <564215.patch.dce99dc62f94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564215#discussion_r4219062530
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/refgen-detector/default.nix b/pkgs/development/python-modules/refgen-detector/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    rich
> +    dnspython
> +    msgpack
> +    psutil
> +  ];
> +
> +  postInstall = ''
> +    runHook preInstall

```suggestion
```
