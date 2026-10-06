From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.python.withPackages: respect package set overrides
Date: Tue, 06 Oct 2026 01:24:48 +0000
Message-ID: <556255.rc4190620198@nixpkgs.nixlore.dev>
In-Reply-To: <556255.rc4190456591@nixpkgs.nixlore.dev>
References: <556255@nixpkgs.nixlore.dev> <556255.rc4190456591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556255#discussion_r4190620198
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/tests.nix b/pkgs/development/interpreters/python/tests.nix
> @@ -211,10 +211,18 @@ let
>            in
>            assert myPython.pkgs.foobar == myPython.pkgs.numpy;

yes, on main too
