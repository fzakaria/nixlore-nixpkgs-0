From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/treefmt: remove K3s test exclusion from yamlfmt
Date: Fri, 12 Dec 2025 23:10:18 +0000
Message-ID: <469989.c3648463086@nixpkgs.nixlore.dev>
In-Reply-To: <469989@nixpkgs.nixlore.dev>
References: <469989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469989#issuecomment-3648463086
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What was the reasoning behind removing the backport label here?

If the logic is that https://github.com/NixOS/nixpkgs/pull/465406 is not backported and therefore backporting _this_ PR will break treefmt on the release branches, then I think the correct thing to do is revert this change until it can be applied to all currently developed versions.
