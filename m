From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: set CC env variable in wrapper
Date: Sun, 21 Sep 2025 02:15:49 +0000
Message-ID: <442368.c3315440727@nixpkgs.nixlore.dev>
In-Reply-To: <442368@nixpkgs.nixlore.dev>
References: <442368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442368#issuecomment-3315440727
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hm, actually, there are [4 cases](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%22set-default%20CC%22&type=code) where we do wrap the compilers; do you think those are mistakes as well, or is there something different?

Not familiar enough with any of those languages. Some may require CC for linking or because they use C as their compilation target.
