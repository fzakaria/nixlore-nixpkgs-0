From: "axunes" <axunes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quake-shareware: init at 1.06
Date: Sat, 21 Mar 2026 18:03:17 +0000
Message-ID: <501176.c4103850204@nixpkgs.nixlore.dev>
In-Reply-To: <501176@nixpkgs.nixlore.dev>
References: <501176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501176#issuecomment-4103850204
X-GitHub-Login: axunes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'm thinking we should just have a quake-shareware package that's explicitly only pak0 (so only 1.06) and have the registered stuff be its own thing, probably outside of nixpkgs, if at all. Most people are either gonna download vkQuake and play shareware, or have their own quake folder with their pak0 and pak1 in id1, so we can just put pak0 in the store (probably still inside id1) and write a wiki page on how someone can set up a quake folder with a symlink to the store if they so choose. And just change those .desktop files to -basedir store/id1. So that's unfree by default. Do you think that's acceptable?
