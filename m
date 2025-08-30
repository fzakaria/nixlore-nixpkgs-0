From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipcat: fix build
Date: Sat, 30 Aug 2025 14:50:50 +0000
Message-ID: <437042.c3239316707@nixpkgs.nixlore.dev>
In-Reply-To: <437042@nixpkgs.nixlore.dev>
References: <437042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437042#issuecomment-3239316707
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @arut-plus Upstream here means https://github.com/xrelkd/clipcat.
> 
> @khaneliman `clipcat` is designed to be used on X or Wayland, so I think it's normal for it to fail to compile on Darwin. Maybe I can open another PR to restrict its build to linux.

That's not true, [Darwin is listed as supported upstream](https://github.com/search?q=repo%3Axrelkd%2Fclipcat%20macos&type=code). 

If it's not building for it and maintainers don't want to fix it for that platform. I'd mark it as a `meta.badPlatforms` until someone fixes the derivation, though.
