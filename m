From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golangci-lint: Build with go 1.25
Date: Wed, 03 Sep 2025 08:15:15 +0000
Message-ID: <433687.rc2318159608@nixpkgs.nixlore.dev>
In-Reply-To: <433687.patch.b78c058e8997@nixpkgs.nixlore.dev>
References: <433687@nixpkgs.nixlore.dev> <433687.patch.b78c058e8997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433687#discussion_r2318159608
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/golangci-lint/package.nix b/pkgs/by-name/go/golangci-lint/package.nix
> @@ -1,13 +1,13 @@
>  {
> -  buildGoModule,
> +  buildGoLatestModule,

Please add a comment why the package requires that version and why it can't use buildGoLatestModule. Comment should also state to check the release notes on update for indication to bump this.
