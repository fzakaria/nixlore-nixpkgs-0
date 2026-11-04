From: "har7an" <har7an@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Rephrase doc-comment of 'legacyPackages'
Date: Wed, 04 Nov 2026 19:00:20 +0000
Message-ID: <565820.c6639397874@nixpkgs.nixlore.dev>
In-Reply-To: <565820@nixpkgs.nixlore.dev>
References: <565820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565820#issuecomment-6639397874
X-GitHub-Login: har7an
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since 2ii applies to both the reason for separation and for omitting the output, the reasoning could be turned on its head, introducing reasons first.

I see your point, but [this commit][1] doesn't follow your train of thought. Reading the commit (which introduced this behavior), the message seems to be: We want all of `nixpkgs` to become a "pure" flake some day, where all packages are exposed in `outputs.packages`. Lacking a short-term solution to achieve this, we resort to `legacyPackages` instead. Or did I miss something? I think both approaches are valid in a way.

> I read the PR description and went to come look for the part that is confusing, but all of the original text that was deleted makes perfect sense to me

Yeah, I originally mixed up a few things after talking to more experienced colleagues and forgot to update the PR description. I'm fixing that right away.

I made two more proposals (see the `fixup!` commits) based on your feedback. I prefer the latest one, but I'm curious to hear your thoughts.

Apart from that I think your comments sound very reasonable. Thanks for disassembling my words so thoroughly and writing such an elaborate answer!

[1]: https://github.com/NixOS/nix/commit/3488fa7c6cef487d3f9501e89894f9e632e678db
