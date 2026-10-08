From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stellar-core: fix build with GCC 16
Date: Thu, 08 Oct 2026 09:55:32 +0000
Message-ID: <569947.rc4217484391@nixpkgs.nixlore.dev>
In-Reply-To: <569947.rc4212776972@nixpkgs.nixlore.dev>
References: <569947@nixpkgs.nixlore.dev> <569947.rc4212776972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569947#discussion_r4217484391
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stellar-core/package.nix b/pkgs/by-name/st/stellar-core/package.nix
> @@ -111,6 +111,16 @@ stdenv.mkDerivation (finalAttrs: {
>    # that version and apply the upstream 1.5.3 source fix in the vendored crate.
>    # https://github.com/nlordell/ethnum-rs/pull/58

oh I forgot to stage the changes when amending, sorry 😵‍💫
fixed!
