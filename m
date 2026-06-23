From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nyxt: 3.12.0 -> 4.0.0
Date: Tue, 23 Jun 2026 01:51:45 +0000
Message-ID: <491363.rc3456507939@nixpkgs.nixlore.dev>
In-Reply-To: <491363.rc2899722161@nixpkgs.nixlore.dev>
References: <491363@nixpkgs.nixlore.dev> <491363.rc2899722161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491363#discussion_r3456507939
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix

>  Tbh I don't see that many packages and users use lisp modules anyway so I don't really see the need to do that but if you say so.

The main issue is nyxt's dependencies newer than quicklisp pinned ones. And there are imcompatible changes that breaks other dependencies in the tree (due to api changes, sbcl, ...). 
And nyxt uses its own submodules instead of quicklisp to manage and pin dependencies. Therefore, the respect of nyxt's submodules is better then using sbclPackages or lispPackages why the current 3.12 packaging uses submodules.
