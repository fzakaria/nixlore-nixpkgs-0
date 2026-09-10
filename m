From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Thu, 10 Sep 2026 00:39:59 +0000
Message-ID: <557896.rc3974382678@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc3964469125@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc3964469125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3974382678
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-docc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-docc/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +    "-enable-testing"
> +  ];
> +
> +  nativeBuildInputs = [
> +    swift
> +    swiftpm
> +  ];
> +

Working on this now. I’m building `swift-docc-render` from source instead of using the pre-built artifact just because I can.
