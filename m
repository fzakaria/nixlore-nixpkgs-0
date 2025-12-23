From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_5: init at 5.5.0
Date: Tue, 23 Dec 2025 12:34:09 +0000
Message-ID: <473564.rc2643051901@nixpkgs.nixlore.dev>
In-Reply-To: <473564.patch.05159343ea28@nixpkgs.nixlore.dev>
References: <473564@nixpkgs.nixlore.dev> <473564.patch.05159343ea28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473564#discussion_r2643051901
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5528,6 +5530,7 @@ with pkgs;
>    lua52Packages = recurseIntoAttrs lua5_2.pkgs;
>    lua53Packages = recurseIntoAttrs lua5_3.pkgs;
>    lua54Packages = recurseIntoAttrs lua5_4.pkgs;
> +  lua55Packages = recurseIntoAttrs lua5_5.pkgs;

todo: either remove this alias or wait for a luarocks version that supports lua 5.5
