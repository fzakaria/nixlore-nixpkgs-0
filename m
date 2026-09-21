From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notonoto: fix build
Date: Mon, 21 Sep 2026 13:58:53 +0000
Message-ID: <561650.c5761693883@nixpkgs.nixlore.dev>
In-Reply-To: <561650@nixpkgs.nixlore.dev>
References: <561650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561650#issuecomment-5761693883
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #537188 is probably relevant here, it's possible you'll wanna put the override definitions in all-packages.nix until that is fully decided just to be super safe.

I don't quite think this warrants the recommendation to instead use `all-packages.nix`, which we are actively trying to empty. _(I merged this because i don't like ping-pong reviews and don't consider this a blocker.)_
