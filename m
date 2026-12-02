From: "alexandru0-dev" <alexandru0-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.{angr,declib}: fix build with pycparser 3.12
Date: Wed, 02 Dec 2026 11:01:15 +0000
Message-ID: <596528.c7343309931@nixpkgs.nixlore.dev>
In-Reply-To: <596528@nixpkgs.nixlore.dev>
References: <596528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596528#issuecomment-7343309931
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after some testing seems that not including `self._typedef_checked_token = None` doesn't seem to create bugs, soo.. +1 from me
