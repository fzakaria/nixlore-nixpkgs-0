From: "MysteryBlokHed" <MysteryBlokHed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] file: 5.45 -> 5.47
Date: Wed, 06 May 2026 16:23:29 +0000
Message-ID: <514964.c4390042347@nixpkgs.nixlore.dev>
In-Reply-To: <514964@nixpkgs.nixlore.dev>
References: <514964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514964#issuecomment-4390042347
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened a PR to `python-magic` upstream to fix the tests. The current release of `python-magic` is years old, however, so I opened a PR here to backport that change. Only two lines of the python-magic source code are changed: #517359
