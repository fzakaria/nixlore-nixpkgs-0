From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: avoid manual throw
Date: Mon, 21 Jul 2025 14:22:29 +0000
Message-ID: <426878.rc2219380400@nixpkgs.nixlore.dev>
In-Reply-To: <426878.patch.4d3f28abcefa@nixpkgs.nixlore.dev>
References: <426878@nixpkgs.nixlore.dev> <426878.patch.4d3f28abcefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426878#discussion_r2219380400
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
> @@ -129,7 +128,7 @@ let
>              mv $out/usr/* $out/
>            '';
>          }
> -        .${system} or throwSystem
> +        .${system}

Same here as above.
