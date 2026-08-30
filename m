From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] go_1_27: 1.27rc3 -> 1.27.0
Date: Sun, 30 Aug 2026 13:55:37 +0000
Message-ID: <556082.rc3889553907@nixpkgs.nixlore.dev>
In-Reply-To: <556082.rc3853108947@nixpkgs.nixlore.dev>
References: <556082@nixpkgs.nixlore.dev> <556082.rc3853108947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556082#discussion_r3889553907
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7311,8 +7311,8 @@ with pkgs;
>    go = go_1_26;
>    buildGoModule = buildGo126Module;
>  
> -  go_latest = go_1_26;
> -  buildGoLatestModule = buildGo126Module;
> +  go_latest = go_1_27;
> +  buildGoLatestModule = buildGo127Module;

If I read the comment above the `go` attribute right, if `go_latest` changes, the `go` attr should point to 1.27 too: https://github.com/NixOS/nixpkgs/blob/e10ea552ae4e25bd79d3281a9a9416b5bc9452df/pkgs/top-level/all-packages.nix#L7310
