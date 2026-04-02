From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-plots: init at 0.8.5
Date: Thu, 02 Apr 2026 06:33:22 +0000
Message-ID: <504949.c4175007917@nixpkgs.nixlore.dev>
In-Reply-To: <504949@nixpkgs.nixlore.dev>
References: <504949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504949#issuecomment-4175007917
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good, you figured it out :)
Sorry for not answering earlier, was a little busy.

Two small things:
1. You added yourself to the maintainers file, but did not reference yourself inside the actual package. So in there should be the meta.maintainers list that then references your name from the maintainers file.
2. With how the commit currently is, the version history of the maintainers file would show "gnome-plots: init...", since the same commit touches both the package file and the maintainers file.

Maybe I was a bit confusing with what I wrote earlier about squashing the commits. The change to the maintainers file should be a single, different commit. So in the end you should have 2 (init gnome-plots:..., maintainers: add...).

You can have a look at this PR as reference: https://github.com/NixOS/nixpkgs/pull/456760, in which I added myself as a maintainer of an abandoned package and to the maintainers file (there are 3 commits, but in your case only make 2).

I hope that's not to confusing to follow
