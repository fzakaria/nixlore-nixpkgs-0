From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rbw: change source to use new supported fork
Date: Thu, 03 Dec 2026 08:43:06 +0000
Message-ID: <594969.rc4782029467@nixpkgs.nixlore.dev>
In-Reply-To: <594969.rc4781999524@nixpkgs.nixlore.dev>
References: <594969@nixpkgs.nixlore.dev> <594969.rc4781999524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594969#discussion_r4782029467
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rb/rbw/package.nix b/pkgs/by-name/rb/rbw/package.nix
> @@ -21,14 +21,16 @@
>  }:
>  rustPlatform.buildRustPackage (finalAttrs: {
>    pname = "rbw";

Please tag me with @ on github if you decided on a direction and need a committer to look over this.
