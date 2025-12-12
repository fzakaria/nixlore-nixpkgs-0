From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] mktoc: init at 4.0.0
Date: Fri, 12 Dec 2025 12:03:09 +0000
Message-ID: <468142.c3646208905@nixpkgs.nixlore.dev>
In-Reply-To: <468142@nixpkgs.nixlore.dev>
References: <468142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468142#issuecomment-3646208905
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KevinGimbel The ofborg checks for linux are both successful. They just complain that they don't find any tests for `maintainers` or for your package `mktoc`, but this is expected behavior, since there are no NixOS Tests assigned for those packages.
