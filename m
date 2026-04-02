From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: build from source
Date: Thu, 02 Apr 2026 02:07:27 +0000
Message-ID: <505715.rc3025506601@nixpkgs.nixlore.dev>
In-Reply-To: <505715.patch.e5bd7c436c88@nixpkgs.nixlore.dev>
References: <505715@nixpkgs.nixlore.dev> <505715.patch.e5bd7c436c88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505715#discussion_r3025506601
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alt-tab-macos/package.nix b/pkgs/by-name/al/alt-tab-macos/package.nix
> @@ -1,29 +1,312 @@
> [...]
> +  ];
> +
> +  # Swift 5.10 compatibility: count(where:), .extraLarge, Liquid Glass
> +  patches = [
> +    ./0002-replace-count-where-with-filter-.count-for-Swift-5.1.patch
> +    ./0003-replace-.extraLarge-with-.large-for-macOS-26-SDK.patch
> +    ./0004-remove-Liquid-Glass-macOS-26-API-for-SDK-14-compatib.patch
> +  ];

Please fix the path names here since they were changed. This should be 1,2,3 rather than 2,3,4.
