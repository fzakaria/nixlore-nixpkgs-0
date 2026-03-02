From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 02 Mar 2026 05:16:35 +0000
Message-ID: <494583.c3982182088@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-3982182088
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since it looks like `package.nix` was renamed to `ceph.nix`, it would be better if the rename were in its own separate commit, so that blame information is preserved.

While I wholeheartedly agree (hence my prior comment), I'm not sure how one would go about renaming a file in a separate commit when the original file has to necessarily change. Am I overlooking a simple solution here?

> It also makes it easier to review the diff for the package derivation.

I am not sure what you mean by that. If you mean a diff akin to `nix-diff` (or whatever the built-in subcommand was), then I also don't see how you could reduce the diff for that since moving the *src* into a separate derivation is borderline required to properly patch the source code for both the C++ and Python build.
