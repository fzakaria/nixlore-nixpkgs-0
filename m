From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bombsquad: 1.7.37 -> 1.7.61
Date: Mon, 27 Apr 2026 14:19:55 +0000
Message-ID: <506281.r4181660916@nixpkgs.nixlore.dev>
In-Reply-To: <506281@nixpkgs.nixlore.dev>
References: <506281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506281#pullrequestreview-4181660916
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I looked into it and the segfault was caused by a weird library lookup employed by the game causing it to pickup an old python libs from my non-root partition. It works fine if I just switch to different working directory before launching it.

Tested on both x86_64- and aarch64-linux.

Side note: I've noticed that the engine for this game is actually open-source: https://github.com/efroemling/ballistica. It would be nice to build it from source though this is out of scope for this PR.

Reviewed-by: marcin-serwin <marcin-serwin@users.noreply.github.com>
