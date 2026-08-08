From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.difftastic: patch executable path
Date: Sat, 08 Aug 2026 11:12:51 +0000
Message-ID: <550447.c5225847307@nixpkgs.nixlore.dev>
In-Reply-To: <550447@nixpkgs.nixlore.dev>
References: <550447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550447#issuecomment-5225847307
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching in executables and friends is common in Nixpkgs.  It makes the patched package self-contained: you do not need to "install" other packages to make it work.

In this specific case, after the patch, users just need to install the `difftastic` elisp package and it will work without adding the `pkgs.difftastic` package.

Generally, this kind of patching is good, but not always.
