From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.eth-utils: disable failing typing tests
Date: Fri, 22 May 2026 22:14:49 +0000
Message-ID: <523103.r4349077955@nixpkgs.nixlore.dev>
In-Reply-To: <523103@nixpkgs.nixlore.dev>
References: <523103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523103#pullrequestreview-4349077955
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good; specifically this test failure seems to have been caused by python/mypy#20929 which was part of mypy v1.20.0 which was brought into Nixpkgs by #517946.

Reviewed-by: samestep <samestep@users.noreply.github.com>
