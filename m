From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustlock: init at 1.0
Date: Thu, 09 Apr 2026 20:46:04 +0000
Message-ID: <508408.r4085231364@nixpkgs.nixlore.dev>
In-Reply-To: <508408@nixpkgs.nixlore.dev>
References: <508408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508408#pullrequestreview-4085231364
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welcome to nixpkgs! The derivation looks good for the most part; I've left you just a few small comments. 

I am a bit concerned that this package might not be ready for inclusion just yet - see the documentation in [pkgs/README.md](https://github.com/NixOS/nixpkgs/tree/master/PKGS/README.md). Specifically it says that the project should be mature, likely to be long-lasting, and have a realistic chance at being used by other people. At this point I'm not sure that can be confidently said.

Do you think that the [Nix User Repository](https://github.com/nix-community/nur) could be a better place for this to live for the time being?
