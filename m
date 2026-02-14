From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cardinal: fix carla-based modules
Date: Sat, 14 Feb 2026 21:27:42 +0000
Message-ID: <490080.c3902552845@nixpkgs.nixlore.dev>
In-Reply-To: <490080@nixpkgs.nixlore.dev>
References: <490080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490080#issuecomment-3902552845
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would something like this fix the standard Carla package too? I'm not on NixOS, so I can't test this, but I remember Carla wouldn't work at all when I was on NixOS. Plugins wouldn't work and the graph view wouldn't show. I don't remember if this was just for the the desktop application or if it was the plugins too (or maybe just plugins).

There are [quite a few](https://github.com/search?q=repo%3AfalkTX%2FCarla%20%2F%5C%2Fusr%2F%20path%3A*.cpp&type=code) results if you search in carla's .cpp files for `/usr`. (only 9 results with github search, but there are 34 with `rg '/usr' -g '*.c{,pp}' | wc -l` if you clone the repo).
