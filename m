From: "redianthus" <redianthus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.smtml: enable bitwuzla support
Date: Fri, 27 Feb 2026 13:39:19 +0000
Message-ID: <493005.c3973016599@nixpkgs.nixlore.dev>
In-Reply-To: <493005@nixpkgs.nixlore.dev>
References: <493005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493005#issuecomment-3973016599
X-GitHub-Login: redianthus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK I see, I think the main reason it is marked as optional upstream is because it can be annoying to install all of them through opam (z3 takes ~30min to build, and in some distributions some of them are hard to install) which is not the case in nixpkgs, but I understand your point.
