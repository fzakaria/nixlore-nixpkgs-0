From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: deno
Date: Sat, 02 May 2026 06:07:12 +0000
Message-ID: <511900.c4363116385@nixpkgs.nixlore.dev>
In-Reply-To: <511900@nixpkgs.nixlore.dev>
References: <511900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511900#issuecomment-4363116385
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> might be a silly question but what exactly is the difference between `nixpkgs-unstable` and `nixos-unstable` concerning this issue? when can I expect those built binaries to hit `nixos-unstable`?

There really isn't any, if there's been no code changes to the package or its dependencies, and it just "started working" due to some external changes, then the store paths should be the same for both branches and even prior commits.

> > The trackers only show if the pull request was merged. It does not mean the binary is already built and in cache.
> 
> Do we have trackers for that part? (Which is really what matters in the end ^^)

Use `hydra-check deno`.
