From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: 0.41.0-unstable-2026-07-06 -> 0.44.0
Date: Fri, 17 Jul 2026 07:29:09 +0000
Message-ID: <542826.rc3601220741@nixpkgs.nixlore.dev>
In-Reply-To: <542826.patch.04603aa37746@nixpkgs.nixlore.dev>
References: <542826@nixpkgs.nixlore.dev> <542826.patch.04603aa37746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542826#discussion_r3601220741
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix

I think it has to be updated for 0.44, because the dependencies are bumped at 545624ef751a85271af4c05a8a296235ffab8785 between the new release and the current nixpkgs version. 

By the way, there is another dependencies update in the newest unreleased HEAD.  How about waiting a 0.45 release to avoid another PR.
