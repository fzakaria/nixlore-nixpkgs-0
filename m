From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] love: fix segfault on Darwin by using CMake build
Date: Mon, 22 Dec 2025 09:20:18 +0000
Message-ID: <473153.c3681170380@nixpkgs.nixlore.dev>
In-Reply-To: <473153@nixpkgs.nixlore.dev>
References: <473153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473153#issuecomment-3681170380
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding `cmake` automatically switches `configurePhase` to that (but also with pre/post hooks, which is good to keep)

Also, are there any reasons to think that switching to CMake on all platforms would be a bad idea?
