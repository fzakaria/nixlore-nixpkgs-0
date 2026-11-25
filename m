From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: fix errors building with Clang 23
Date: Wed, 25 Nov 2026 21:41:32 +0000
Message-ID: <593134.c7175415019@nixpkgs.nixlore.dev>
In-Reply-To: <593134@nixpkgs.nixlore.dev>
References: <593134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593134#issuecomment-7175415019
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If it’s tzdata that’s failing, you need #582577 if building directly on #562683.

Thanks, yes, it was tzdata at first.

I gave up on building for now, but apart from my `fetchpatch` comment, your diff looks good.

Feel free to let me know when everything works on your end, then I'll have another look :)
