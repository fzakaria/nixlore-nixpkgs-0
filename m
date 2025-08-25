From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.msgraph-core: Fix missing dependency
Date: Mon, 25 Aug 2025 17:07:44 +0000
Message-ID: <436822.rc2298646126@nixpkgs.nixlore.dev>
In-Reply-To: <436822.patch.32617b57880e@nixpkgs.nixlore.dev>
References: <436822@nixpkgs.nixlore.dev> <436822.patch.32617b57880e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436822#discussion_r2298646126
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/msgraph-core/default.nix b/pkgs/development/python-modules/msgraph-core/default.nix
> @@ -36,6 +37,7 @@ buildPythonPackage rec {
>      microsoft-kiota-abstractions
>      microsoft-kiota-authentication-azure
>      microsoft-kiota-http
> +    microsoft-kiota-serialization-json
>      requests
>    ];

```suggestion
  ] ++ httpx.optional-dependencies.http2;
```
