From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] swift: 5.10.1 -> 6.2.4
Date: Wed, 09 Sep 2026 04:01:47 +0000
Message-ID: <557896.rc3964516403@nixpkgs.nixlore.dev>
In-Reply-To: <557896.rc3963769131@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev> <557896.rc3963769131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896#discussion_r3964516403
X-GitHub-Login: booxter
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

Up to you. Since you are going to move to 6.3+ right away, this may not be a big deal.
