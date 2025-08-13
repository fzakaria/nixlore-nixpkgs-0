From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] [25.05] telegram-desktop: 5.13.1 -> 6.0.2, tdlib: 1.8.47 -> 1.8.52, update forks
Date: Wed, 13 Aug 2025 15:08:05 +0000
Message-ID: <433177.c3184317815@nixpkgs.nixlore.dev>
In-Reply-To: <433177@nixpkgs.nixlore.dev>
References: <433177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433177#issuecomment-3184317815
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah... but that's required I guess if I want to get `telegram-desktop` all the way up to 6.0.2.

Yes, absolutely. My comment was meant more along the way "that's why we didn't notice it, so far".

> Edit: I guess your PR isn't merged yet, so that would not fix everything but at least we have ruled that one out 😅

Correct. In fact, because `h` is an invalid character for the hash, I think the regex even picked up the correct hash. But the commit hash was not clickable in the commit message.. ;)
