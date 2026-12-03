From: "TimotheFCN" <TimotheFCN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: change source to use new supported fork
Date: Thu, 03 Dec 2026 12:48:51 +0000
Message-ID: <594969.rc4784896392@nixpkgs.nixlore.dev>
In-Reply-To: <594969.rc4781999524@nixpkgs.nixlore.dev>
References: <594969@nixpkgs.nixlore.dev> <594969.rc4781999524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594969#discussion_r4784896392
X-GitHub-Login: TimotheFCN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
> @@ -21,14 +21,16 @@
>  }:
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "rbw";

@Mic92 Your idea sounds like a good middle ground, but honestly both work for me, so I'll leave it up to the community.
Either way, I'm happy to help and to be added as a nixpkgs maintainer for it, whether it ends up as `rbw` or `rbw-ng`.
