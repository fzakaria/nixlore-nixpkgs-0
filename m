From: "jimmidyson" <jimmidyson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: Build with go 1.25
Date: Wed, 03 Sep 2025 08:51:41 +0000
Message-ID: <433687.rc2318272903@nixpkgs.nixlore.dev>
In-Reply-To: <433687.rc2318159608@nixpkgs.nixlore.dev>
References: <433687@nixpkgs.nixlore.dev> <433687.rc2318159608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433687#discussion_r2318272903
X-GitHub-Login: jimmidyson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golangci-lint/package.nix b/pkgs/by-name/go/golangci-lint/package.nix
> @@ -1,13 +1,13 @@
>  {
> -  buildGoModule,
> +  buildGoLatestModule,

Comment added.
