From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightdiamond-cursors: init at 0-unstable-2025-09-23
Date: Wed, 24 Sep 2025 08:21:51 +0000
Message-ID: <445728.rc2374928095@nixpkgs.nixlore.dev>
In-Reply-To: <445728.patch.d20b0897def4@nixpkgs.nixlore.dev>
References: <445728@nixpkgs.nixlore.dev> <445728.patch.d20b0897def4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445728#discussion_r2374928095
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nightdiamond-cursors/package.nix b/pkgs/by-name/ni/nightdiamond-cursors/package.nix
> @@ -0,0 +1,32 @@
> +{

Maybe the file could be relocated to `pkgs/by-name/ni/nightdiamond-cursors/package.nix`? `pkgs/by-name` is where most new packages go, unless there is a good reason for them not to.
