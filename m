From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robot-descriptions: 2.0.0 -> 3.0.0
Date: Wed, 15 Jul 2026 08:42:45 +0000
Message-ID: <542045.r4702409576@nixpkgs.nixlore.dev>
In-Reply-To: <542045@nixpkgs.nixlore.dev>
References: <542045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542045#pullrequestreview-4702409576
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

checked changelog.
viser fails also on master with the same error:
```
python3.14-viser> Checking runtime dependencies for viser-1.0.30-py3-none-any.whl
python3.14-viser>   - rich<15.0.0,>=13.3.3 not satisfied by version 15.0.0
```
I'll fix this in another PR

Reviewed-by: nim65s <nim65s@users.noreply.github.com>
