From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/p2pool: init module
Date: Thu, 09 Oct 2025 06:19:01 +0000
Message-ID: <427723.c3384284042@nixpkgs.nixlore.dev>
In-Reply-To: <427723@nixpkgs.nixlore.dev>
References: <427723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427723#issuecomment-3384284042
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems tuned for running both the Monero and p2pool node on the same machine.
> 
> One other thing I would really like would be to be able to specify multiple Monero nodes, but it can be done with extraArgs.

@albertlarsan68 This does seem like kind of a niche thing to do. I feel like the vast majority of people who run P2Pool run it with just their local node, but I could be wrong... Anyhow as you said it can be done with extraArgs, so I'd rather not add a dedicated option for this just yet.
