From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smithy-cli: 1.68.0 -> 1.72.1
Date: Mon, 27 Jul 2026 18:53:40 +0000
Message-ID: <546252.rc3660044318@nixpkgs.nixlore.dev>
In-Reply-To: <546252.patch.65361b5475ec@nixpkgs.nixlore.dev>
References: <546252@nixpkgs.nixlore.dev> <546252.patch.65361b5475ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546252#discussion_r3660044318
X-GitHub-Login: eveeifyeve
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

What happened when you tried [corretto17](https://search.nixos.org/packages?channel=unstable&query=corretto#show=corretto17)? I am just curious about the overriding in a package, which we don't usually recommend, if you need to do overriding then it's recommended that you do it in all-packages.
