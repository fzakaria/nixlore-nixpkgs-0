From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.peeringdb: init at 2.3.0
Date: Sun, 19 Oct 2025 13:05:57 +0000
Message-ID: <444659.r3354517366@nixpkgs.nixlore.dev>
In-Reply-To: <444659@nixpkgs.nixlore.dev>
References: <444659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444659#pullrequestreview-3354517366
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I did an initial review of a single package, but the issues pointed out affect all packages.

Within the python package set all python packages are in direct scope and must be imported directly as function arguments.

Also, please check if you can enable test suites. For django that usually means `pytestCheckHook` and `pytest-django`.
