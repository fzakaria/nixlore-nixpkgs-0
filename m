From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: build from source
Date: Sun, 19 Apr 2026 07:17:11 +0000
Message-ID: <505715.rc3106430745@nixpkgs.nixlore.dev>
In-Reply-To: <505715@nixpkgs.nixlore.dev>
References: <505715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505715#discussion_r3106430745
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alt-tab-macos/0003-remove-Liquid-Glass-macOS-26-API-for-SDK-14-compatib.patch b/pkgs/by-name/al/alt-tab-macos/0003-remove-Liquid-Glass-macOS-26-API-for-SDK-14-compatib.patch
> @@ -0,0 +1,94 @@
> +From a1a93b3e6d5428228f00c227f327ae43f8541511 Mon Sep 17 00:00:00 2001
> +From: nixpkgs <nix@nixpkgs>
> +Date: Wed, 1 Apr 2026 17:56:21 +0300
> +Subject: [PATCH 3/3] remove Liquid Glass (macOS 26 API) for SDK 14

Why are we building with SDK 14? There is `apple-sdk_26` in Nixpkgs.
