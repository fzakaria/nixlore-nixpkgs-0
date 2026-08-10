From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: replace `map (x: x.attr)` with `catAttrs`
Date: Mon, 10 Aug 2026 18:25:47 +0000
Message-ID: <551152.c5244281976@nixpkgs.nixlore.dev>
In-Reply-To: <551152@nixpkgs.nixlore.dev>
References: <551152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551152#issuecomment-5244281976
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure if that's meaningful. The lookups certainly occur, but in a primop that doesn't count them. It also needs to perform a symbol lookup.

Right ;)

Would it make sense to count those as well?
