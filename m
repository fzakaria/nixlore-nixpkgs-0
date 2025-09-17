From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.xcode: add 26
Date: Wed, 17 Sep 2025 12:17:45 +0000
Message-ID: <443493.rc2355322949@nixpkgs.nixlore.dev>
In-Reply-To: <443493.patch.376282d8490c@nixpkgs.nixlore.dev>
References: <443493@nixpkgs.nixlore.dev> <443493.patch.376282d8490c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443493#discussion_r2355322949
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -172,6 +172,8 @@ makeScopeWithSplicing' {
>            xcode_16_2
>            xcode_16_3
>            xcode_16_4
> +          xcode_26
> +          xcode_26_Apple_silicon

Let me know if this package name for the Apple silicon version is fine.
cc @toonn
