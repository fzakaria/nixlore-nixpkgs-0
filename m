From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 09 Sep 2026 02:24:44 +0000
Message-ID: <557896.rc3964081317@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc3963769131@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc3963769131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3964081317
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftpm/package.nix
> @@ -0,0 +1,169 @@
> [...]
> +    swift-driver
> +    swift-llbuild
> +    swift-syntax-no-toolchain
> +    swift-system
> +    swift-tools-support-core
> +  ];
> +
> +  postInstall =

It looks like they deleted them then added them back. 😑

I can patch them back in. They’re there in the Swift 6.3 and Swift 6.4 toolchains bundled with Xcode.
