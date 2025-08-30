From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: fix build
Date: Sat, 30 Aug 2025 14:58:32 +0000
Message-ID: <437042.c3239322014@nixpkgs.nixlore.dev>
In-Reply-To: <437042@nixpkgs.nixlore.dev>
References: <437042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437042#issuecomment-3239322014
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's not true, [Darwin is listed as supported upstream](https://github.com/search?q=repo%3Axrelkd%2Fclipcat%20macos&type=code).

My fault.

> If it's not building for it and maintainers don't want to fix it for that platform. I'd mark it as a meta.badPlatforms until someone fixes the derivation, though.

It seems that it's caused by dependency `notify` (see also https://github.com/NixOS/nixpkgs/pull/427982#issuecomment-3131021841). I'll use `badPlatforms` until `notify` is fixed.
