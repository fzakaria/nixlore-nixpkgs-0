From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bhash: init at 1.0.4
Date: Mon, 29 Jun 2026 14:14:24 +0000
Message-ID: <535490.r4592551518@nixpkgs.nixlore.dev>
In-Reply-To: <535490@nixpkgs.nixlore.dev>
References: <535490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535490#pullrequestreview-4592551518
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hey @aluoty,

Welcome to Nixpkgs! Your code looks mostly good to me, with just one small comment. But like Uzlkav said, [our guidelines](https://github.com/NixOS/Nixpkgs/tree/master/pkgs/README.md) require packages to have a certain level of maturity to be added. Specifically, they say that the project should be likely to be long-lasting, and have a realistic chance at being used by other people. At this point I'm not sure that can be confidently said.

However,  the beauty of Nix is that it's incredibly easy to make and use your own packages. Because you control the upstream, you could add a `flake.nix` file to the repo, which anyone can easily incorporate into their config.   Not everything needs to be in Nixpkgs :)
