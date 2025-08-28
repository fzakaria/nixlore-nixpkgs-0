From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codex: 0.23.0 -> 0.25.0
Date: Thu, 28 Aug 2025 14:08:17 +0000
Message-ID: <437598.c3233653910@nixpkgs.nixlore.dev>
In-Reply-To: <437598@nixpkgs.nixlore.dev>
References: <437598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437598#issuecomment-3233653910
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder what's the real world benefit of running the tests if we have to continuously keep skipping some of them (and that being the default behavior as soon as we see a test fail). Might as well just switch `doCheck = false` for such a fast moving target.

True. I was also thinking about that. If you're okay with that I'll skip the tests beginning with the next update.
