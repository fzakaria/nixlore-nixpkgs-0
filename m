From: "chocoblocko9" <chocoblocko9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdl2-compat: fix build on musl
Date: Tue, 02 Jun 2026 15:51:38 +0000
Message-ID: <527130.c4604179449@nixpkgs.nixlore.dev>
In-Reply-To: <527130@nixpkgs.nixlore.dev>
References: <527130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527130#issuecomment-4604179449
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Or is there some reason to not do this for glibc?

No, not really any reason as far as I can see, I just wanted to be as unobtrusive as possible as a baseline but yeah I can just drop the conditional. I'm pretty sure I already tested it on glibc but ill test again to be sure and will push changes then
