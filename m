From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtorrent-rasterbar-1_2_x: 1.2.19 -> 1.2.20, fix build on darwin
Date: Mon, 23 Nov 2026 20:46:37 +0000
Message-ID: <592180.c7113541611@nixpkgs.nixlore.dev>
In-Reply-To: <592180@nixpkgs.nixlore.dev>
References: <592180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592180#issuecomment-7113541611
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What I got is that it should be built with cmake instead of autoreconf(maybe), but I was not able to convince the llm to give something good. The last error I got seems similar to what libtorrent-rasterbar-2_0_x was confronted with.

Yes, AFAIK to use this with qbittorrent it needs to be built with cmake, but nixpkgs qbittorrent never used 1_2_x. For now, this change updates the package and unbreak darwin, but I will look into that later.

I'd need to make sure that a cmake build will not break existing Python bindings users (if there are any), but it seems doable.
