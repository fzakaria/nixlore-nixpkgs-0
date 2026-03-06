From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvAdapters: add `overrideMkDerivationArgs`
Date: Fri, 06 Mar 2026 01:02:13 +0000
Message-ID: <496862.rc2893172063@nixpkgs.nixlore.dev>
In-Reply-To: <496862.patch.3c4cf6301aef@nixpkgs.nixlore.dev>
References: <496862@nixpkgs.nixlore.dev> <496862.patch.3c4cf6301aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496862#discussion_r2893172063
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix

👍🏿 to what Connor said, and thank you for picking this up! I'd also appreciate if you documented (ideally in a commit message) the particular use-case that prompted you to revisit this change, so whoever edits the file later knows why not to hide/remove this again. I'll also add it was intentional that the old commit abstained from moving code where possible so as to keep git-blame easily traceable, but no strong feelings there (besides, I'm ever confused about when does Nix create an intermediate value for these function applications and when it doesn't). Same for the "make previously internal function public" commit message

And for the `@username` and `#pr-number` bits, you may want to check out `co-authored-by:` and `git cherry-pick -x` if you haven't before/don't want to be presumptious
