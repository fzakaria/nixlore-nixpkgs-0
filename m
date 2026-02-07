From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.15.4 -> 0.15.5
Date: Sat, 07 Feb 2026 10:17:15 +0000
Message-ID: <487695.rc2777394404@nixpkgs.nixlore.dev>
In-Reply-To: <487695.patch.4bdefbce25af@nixpkgs.nixlore.dev>
References: <487695@nixpkgs.nixlore.dev> <487695.patch.4bdefbce25af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487695#discussion_r2777394404
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
> @@ -137,17 +137,16 @@ let
>  in
>  goBuild (finalAttrs: {
>    pname = "ollama";
> -  # don't forget to invalidate all hashes each update

don't remove this comment
