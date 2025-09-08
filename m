From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ocamlPackages.conan: init at 0.0.6
Date: Mon, 08 Sep 2025 10:49:39 +0000
Message-ID: <441127.c3265723275@nixpkgs.nixlore.dev>
In-Reply-To: <441127@nixpkgs.nixlore.dev>
References: <441127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441127#issuecomment-3265723275
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason the eval thinks zero packages have been added by this PR. Is `ocamlPackages` excluded from hydra (like with `vimPlugins`)? Or maybe something else is going on here?


This is annoying for me personally, as it makes it slightly less convenient to run [nixpkgs-review-gha](https://github.com/Defelo/nixpkgs-review-gha) for testing the build on multiple platforms. \
_(cc @Defelo: maybe we shouldn't always disable the `shortcut.js` button for zero-rebuild PRs, so that I can (e.g.) run with `--package ocamlPackages`? EDIT: although that [fails miserably anyway](https://github.com/MattSturgeon/nixpkgs-review-gha/actions/runs/17548337796))_

_(cc @NixOS/nixpkgs-ci again; maybe we need to open an issue to discuss how to deal with rebuilds for non-hydra attributes?)_
