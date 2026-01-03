From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] prefetch-npm-deps: add cacheVersion for packument support
Date: Sat, 03 Jan 2026 06:35:08 +0000
Message-ID: <470517.c3706826107@nixpkgs.nixlore.dev>
In-Reply-To: <470517@nixpkgs.nixlore.dev>
References: <470517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470517#issuecomment-3706826107
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure I understand how that would cause different runs to have extra/less packuments… shouldn’t they always have the same result?
> 
> Presumably the requests are always failing?

I thinks it's network concurrency or the order in which requests are made. Once a name has anlias is resolved it no longer need to make the request for the original.
