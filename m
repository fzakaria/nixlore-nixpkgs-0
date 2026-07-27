From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poppler: fix mat2 build on Darwin by backporting upstream bugfix
Date: Mon, 27 Jul 2026 01:11:50 +0000
Message-ID: <546126.rc3653886940@nixpkgs.nixlore.dev>
In-Reply-To: <546126@nixpkgs.nixlore.dev>
References: <546126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546126#discussion_r3653886940
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mat2/default.nix b/pkgs/development/python-modules/mat2/default.nix
> @@ -1,6 +1,5 @@
>  {
>    lib,
> -  stdenv,

Seems a bit unrelated to the primary goal of the PR. Maybe split into a separate commit.
