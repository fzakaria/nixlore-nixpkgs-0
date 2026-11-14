From: "1sixth" <1sixth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-handler: improve packaging
Date: Sat, 14 Nov 2026 01:30:59 +0000
Message-ID: <587591.rc4570581236@nixpkgs.nixlore.dev>
In-Reply-To: <587591.rc4567226804@nixpkgs.nixlore.dev>
References: <587591@nixpkgs.nixlore.dev> <587591.rc4567226804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587591#discussion_r4570581236
X-GitHub-Login: 1sixth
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

Because it's usually preferred and we don't really need to use shell features here. See https://github.com/NixOS/nixpkgs/blob/79f65d7147d5e82462d5de9fe69e4247da232d5e/doc/stdenv/stdenv.chapter.md?plain=1#L1208-L1211
