From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [25.05] telegram-desktop: 5.13.1 -> 6.0.2, tdlib: 1.8.47 -> 1.8.52, update forks
Date: Wed, 13 Aug 2025 14:54:53 +0000
Message-ID: <433177.c3184269426@nixpkgs.nixlore.dev>
In-Reply-To: <433177@nixpkgs.nixlore.dev>
References: <433177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433177#issuecomment-3184269426
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 18 commits to check is definitely more than the regular backport

Yeah... but that's required I guess if I want to get `telegram-desktop` all the way up to 6.0.2.

> The first two characters `ch` should be removed.

Yeah that was most likely me using `jj desc` again, and then accidentally writing the cherry-picked-by format wrong. I'll fix it.

Edit: I guess your PR isn't merged yet, so that would not fix everything but at least we have ruled that one out 😅
