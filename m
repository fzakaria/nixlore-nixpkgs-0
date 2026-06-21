From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cider-2: 3.1.8 -> 4.0.0
Date: Sun, 21 Jun 2026 09:21:23 +0000
Message-ID: <531286.rc3448187481@nixpkgs.nixlore.dev>
In-Reply-To: <531286.patch.e447062c9714@nixpkgs.nixlore.dev>
References: <531286@nixpkgs.nixlore.dev> <531286.patch.e447062c9714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531286#discussion_r3448187481
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cider-2/package.nix b/pkgs/by-name/ci/cider-2/package.nix
> @@ -18,11 +18,11 @@
>  }:
>  stdenv.mkDerivation rec {

small nit, lets drop the rec and use final attrs pattern

otherwise lgtm
