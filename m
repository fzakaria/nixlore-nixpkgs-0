From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] readwise-cli: init at 0.5.5
Date: Mon, 11 May 2026 15:51:30 +0000
Message-ID: <508682.r4265205557@nixpkgs.nixlore.dev>
In-Reply-To: <508682@nixpkgs.nixlore.dev>
References: <508682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508682#pullrequestreview-4265205557
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to Nixpkgs! Thanks for working on this.

Your code looks good to me, but please squash your follow-up changes into the commit originally adding the package. (You should still keep the one adding you as maintainer separate.)

I am a bit concerned that this package might not meet the requirements for inclusion outlined in [pkgs/README.md](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md) --- specifically, it says that the project should be mature, likely to be long-lasting, and have a realistic chance at being used by other people. At this point I'm not sure that can be confidently said.

Do you think that this could be better suited for the [Nix User Repository](https://github.com/nix-community/NUR) for the time being?
