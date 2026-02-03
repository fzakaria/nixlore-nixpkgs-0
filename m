From: "sephii" <sephii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.wagtail-localize: 1.12.2 -> 1.13
Date: Tue, 03 Feb 2026 08:33:16 +0000
Message-ID: <485282.r3743823861@nixpkgs.nixlore.dev>
In-Reply-To: <485282@nixpkgs.nixlore.dev>
References: <485282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485282#pullrequestreview-3743823861
X-GitHub-Login: sephii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The build failure on Python 3.14 seems to be related to the `redis-py` version in nixpkgs (6.2.0) not being compatible with Python 3.14 (added in 7.1.0).

Reviewed-by: sephii <sephii@users.noreply.github.com>
