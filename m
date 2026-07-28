From: "Yoquec" <Yoquec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy-cli: 1.68.0 -> 1.72.1
Date: Tue, 28 Jul 2026 14:07:18 +0000
Message-ID: <546252.rc3666208396@nixpkgs.nixlore.dev>
In-Reply-To: <546252.rc3660044318@nixpkgs.nixlore.dev>
References: <546252@nixpkgs.nixlore.dev> <546252.rc3660044318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546252#discussion_r3666208396
X-GitHub-Login: Yoquec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smithy-cli/package.nix b/pkgs/by-name/sm/smithy-cli/package.nix
> @@ -1,30 +1,48 @@
> [...]
> +      "java.logging"
> +      "java.naming"
> +      "java.xml"
> +      "jdk.crypto.ec"
> +    ];
> +    jdk = jdk_headless;
> +  };
> +in

Same discussion we had in https://github.com/NixOS/nixpkgs/pull/523679#discussion_r3448497783. We try to avoid overrides in the tree. I'm fine with using plain `jre`. Downstream consumers can override it.
