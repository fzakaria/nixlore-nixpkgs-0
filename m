From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] murale: init at 1.0.0
Date: Sat, 20 Jun 2026 21:00:49 +0000
Message-ID: <533687.c4759975010@nixpkgs.nixlore.dev>
In-Reply-To: <533687@nixpkgs.nixlore.dev>
References: <533687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533687#issuecomment-4759975010
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to Nixpkgs! Thanks for working on this.

The code looks good to me, but I am a bit concerned that this package might not meet the requirements for inclusion outlined in [pkgs/README.md](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md) --- specifically, it says that the project should be mature, likely to be long-lasting, and have a realistic chance at being used by other people. At this point I'm not sure that can be confidently said.

The beauty of Nix, though, is that it's incredibly easy to maintain your own package definitions. You could include this in your own configuration, or create/upstream a public flake to use this package. Not everything needs to be in Nixpkgs :)

Do you think that one of those options could work better for the time being until the package is more established?
