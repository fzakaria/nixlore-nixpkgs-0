From: "poelzi" <poelzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bootstrap rust
Date: Sat, 06 Jun 2026 00:02:35 +0000
Message-ID: <528074.c4636512189@nixpkgs.nixlore.dev>
In-Reply-To: <528074@nixpkgs.nixlore.dev>
References: <528074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528074#issuecomment-4636512189
X-GitHub-Login: poelzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> answer winter's question, please. and I'm not talking about intermediate versions, how long does the first rustc(one built by mrustc and the one that rustc builds) and the final rustc take to build?

I told you, ~ 45 minutes on my machine. 20-30 min for mrustc -> rust1.90 bootstrapping and then the rest until 1.96
