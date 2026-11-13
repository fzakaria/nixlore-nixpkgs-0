From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-handler: improve packaging
Date: Fri, 13 Nov 2026 18:42:55 +0000
Message-ID: <587591.rc4567226804@nixpkgs.nixlore.dev>
In-Reply-To: <587591.patch.3b58e85255d5@nixpkgs.nixlore.dev>
References: <587591@nixpkgs.nixlore.dev> <587591.patch.3b58e85255d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587591#discussion_r4567226804
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv-handler/package.nix b/pkgs/by-name/mp/mpv-handler/package.nix
> @@ -2,7 +2,7 @@
>    lib,
>    rustPlatform,
>    fetchFromGitHub,
> -  makeWrapper,
> +  makeBinaryWrapper,

Why makeBinaryWrapper?
