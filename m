From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellar-core: fix build with GCC 16
Date: Wed, 07 Oct 2026 22:42:39 +0000
Message-ID: <569947.rc4212776972@nixpkgs.nixlore.dev>
In-Reply-To: <569947.patch.d18e03fd11e7@nixpkgs.nixlore.dev>
References: <569947@nixpkgs.nixlore.dev> <569947.patch.d18e03fd11e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569947#discussion_r4212776972
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stellar-core/package.nix b/pkgs/by-name/st/stellar-core/package.nix
> @@ -111,6 +111,16 @@ stdenv.mkDerivation (finalAttrs: {
>    # that version and apply the upstream 1.5.3 source fix in the vendored crate.
>    # https://github.com/nlordell/ethnum-rs/pull/58

i meant this comment, which applies to the `shopt -s nullglob` stuff below
