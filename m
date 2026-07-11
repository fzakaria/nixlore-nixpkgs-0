From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] celestia: 1.6.4 -> 1.6.4-unstable-2026-07-02
Date: Sat, 11 Jul 2026 01:08:41 +0000
Message-ID: <540555.c4941000104@nixpkgs.nixlore.dev>
In-Reply-To: <540555@nixpkgs.nixlore.dev>
References: <540555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540555#issuecomment-4941000104
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmhmhmhm the one thing that sucks about this a little is, the data will be basically cached twice (once in the content package, and then once when it's actually in celestia)

I'll see if I can sort that out in another commit (how exactly, im not sure honestly, I gotta think)
