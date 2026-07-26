From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.inline-snapshot: 0.34.2 -> 0.36.0
Date: Sun, 26 Jul 2026 18:43:31 +0000
Message-ID: <543695.c5084871017@nixpkgs.nixlore.dev>
In-Reply-To: <543695@nixpkgs.nixlore.dev>
References: <543695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543695#issuecomment-5084871017
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review, and sorry for the delay. I've addressed everything, with one inline question about `tests/test_typing.py`.

`0.35.2` also fixed the `PYTHONPATH` issue upstream, so I was able to drop that patch as a nice side effect of the target version bump.
