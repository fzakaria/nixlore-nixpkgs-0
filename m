From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.xcode: add 26
Date: Fri, 19 Sep 2025 13:20:38 +0000
Message-ID: <443493.rc2362875593@nixpkgs.nixlore.dev>
In-Reply-To: <443493.rc2355322949@nixpkgs.nixlore.dev>
References: <443493@nixpkgs.nixlore.dev> <443493.rc2355322949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443493#discussion_r2362875593
X-GitHub-Login: toonn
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

Don't have a strong opinion on this. The only alternative that comes to mind is using `aarch64` instead.
