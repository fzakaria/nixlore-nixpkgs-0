From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/ISSUE_TEMPLATE: request a minimal flake.nix
Date: Wed, 14 Oct 2026 05:09:17 +0000
Message-ID: <570710.c6161375037@nixpkgs.nixlore.dev>
In-Reply-To: <570710@nixpkgs.nixlore.dev>
References: <570710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570710#issuecomment-6161375037
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the review!

I def see your perspective that a submitted repo that can be pulled down is a high bar and maybe a north star we should keep in mind as a future iteration, but I worry we may be reaching for it too soon.

I think a better approach would be to :: 

1. Start with asking for an optional `flake.nix` reproduction.
2. Gather user feedback and see how folks use the field during reports over a few weeks/months. 
3. Bar raise reproduction example template and make the feild required.
4. Then once people are already populating the field, its an easier ask to make it a repo.

This way we can see how well including a `flake.nix` works and iterate. Who knows, maybe this isn't going to catch on and we need to pivot to a different way to reproduce bugs. It's a lot easier to pivot when its just an optional section

> Another issue template that this might be useful on is the missing documentation one, which already asks the user to write a documentation draft, but I still need to ask the docs team what they want out of that template, so we can leave it as is for now.

totally aligned here. if the flake.nix helps with bug reports then we can iterate to expand it to documentation issues as well! lmk what the documentation team says and we can
