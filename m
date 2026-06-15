From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] createrepo-rs: init at 0.1.9
Date: Mon, 15 Jun 2026 14:15:57 +0000
Message-ID: <531948.r4498159395@nixpkgs.nixlore.dev>
In-Reply-To: <531948@nixpkgs.nixlore.dev>
References: <531948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531948#pullrequestreview-4498159395
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to Nixpkgs! Thanks for working on this.

The code looks good for the most part; I've left you just one small comment. However, I am a bit concerned that this package might not meet the requirements for inclusion outlined in [pkgs/README.md](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md) --- specifically, it says that the project should be mature, likely to be long-lasting, and have a realistic chance at being used by other people. At this point I'm not sure that can be confidently said.

Do you think that this could be better suited for the [Nix User Repository](https://github.com/nix-community/NUR) for the time being? Alternatively, I see you control the upstream repository. Perhaps including a `flake.nix` file could work well? The beauty of Nix is that it's incredibly easy to independently package your tools.

(Also, please note our AI/automation policy.)
