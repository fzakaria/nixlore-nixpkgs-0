From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lima-additional-guestagents: remove unused inputs
Date: Tue, 20 Jan 2026 09:14:07 +0000
Message-ID: <479581.c3771819929@nixpkgs.nixlore.dev>
In-Reply-To: <479581@nixpkgs.nixlore.dev>
References: <479581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479581#issuecomment-3771819929
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In other package managers, additional guest agents usually work just by installing them together. Upstream probably split the package for that reason.

>However, it also makes me think that it isn't desirable that the packages don't work as-is. Is the original split between the Lima main package and the additional guest agents, warranted? Should the guest agents package be tweaked to be more "Nix aware" so that it would work correctly?

But I have never seen such a thing between packages in nixpkgs. Do you know of any good way to handle this?
