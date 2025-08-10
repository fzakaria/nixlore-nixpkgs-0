From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-rebase: add -f to the filter-branch invocation
Date: Sun, 10 Aug 2025 15:37:48 +0000
Message-ID: <432514.c3172719352@nixpkgs.nixlore.dev>
In-Reply-To: <432514@nixpkgs.nixlore.dev>
References: <432514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432514#issuecomment-3172719352
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, the first commit from the patchset I rebased contains every single Nix-in-markdown snippet reformatted 🤡

This means you likely ran an outdated version of `treefmt`, not from the latest master branch. Formatting these codeblocks was introduced in #427460.

Edit: Although... if you get the reformatting for the codeblocks, but their format changes.. that looks more like "latest treefmt, but outdated `nixfmt`". You might need to run all of these inside a `nix-shell`, so that the `nixfmt` available is 1.0.0. It could be that you ran it outside a nix-shell and had system-wide `nixfmt` installed from `nixfmt-classic` or so?
