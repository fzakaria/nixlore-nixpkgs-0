From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Fri, 27 Feb 2026 06:20:32 +0000
Message-ID: <494583.c3971041237@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-3971041237
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found #455889.… in which I already commented.… because I remembered mentioning something about inheriting the *src* proper for the Python package subbuild, which is exactly the thing this suffers from right now, and apparently I've just coded out the absolute mess that I had in mind back then.

So this PR solves the minor issue of needing the patches for both the Python and C++ codebase, however it's become a bit convoluted and unreadable and probably doesn't adhere to the best-practices which hopefully exist for this exact use-case.

Since I'm also apparently duplicating an entire PR because I forgot that the other PR already exists, I'm not sure what to do with this tbh ^^"
