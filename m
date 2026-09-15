From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] motrix-next: 3.9.8 -> 3.9.9
Date: Tue, 15 Sep 2026 02:35:48 +0000
Message-ID: <562060.rc4011403502@nixpkgs.nixlore.dev>
In-Reply-To: <562060.patch.40573bef70cd@nixpkgs.nixlore.dev>
References: <562060@nixpkgs.nixlore.dev> <562060.patch.40573bef70cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562060#discussion_r4011403502
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/motrix-next/package.nix b/pkgs/by-name/mo/motrix-next/package.nix
> @@ -75,8 +75,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    cargoRoot = "src-tauri";
>    buildAndTestSubdir = finalAttrs.cargoRoot;
>  
> -  # Some tests on macOS attempt to retrieve system settings, such as the default browser and system proxy.

substituteInPlace in tauri's linux.rs for /usr/bin/true and false will fix the tests ++ may actually matter at runtime
