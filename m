From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper: init at 0.128.0
Date: Thu, 02 Jul 2026 21:27:12 +0000
Message-ID: <537919.r4621264757@nixpkgs.nixlore.dev>
In-Reply-To: <537919@nixpkgs.nixlore.dev>
References: <537919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537919#pullrequestreview-4621264757
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to Nixpkgs! Thanks for working on this.

The code looks good to me. However, I am a bit concerned that this package might not meet the requirements for inclusion outlined in [pkgs/README.md](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md) --- specifically, it says that the project should be mature, likely to be long-lasting, and have a realistic chance at being used by other people. At this point I'm not sure that can be confidently said.

Do you think that this could be better suited for the [Nix User Repository](https://github.com/nix-community/NUR) for the time being? Alternatively, I see you control the upstream repository. Perhaps including a `flake.nix` file could work well? The beauty of Nix is that it's incredibly easy to make and use your own packages; not everything needs to be in Nixpkgs :)

Also, please split your PR into two commits: the first adding you as maintainer, and the second adding the package.

Finally, I an a bit concerned about replacing the package name so soon. I'm not sure what the official policy is here, but I'd personally like it to stay for a release cycle or two longer before silently swapping them. You can wait for a third opinion on this though if you'd prefer.
