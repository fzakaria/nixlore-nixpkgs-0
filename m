From: "ismay-tue" <ismay-tue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luciole: init at 1.1.0
Date: Fri, 04 Dec 2026 20:11:40 +0000
Message-ID: <589626.c7422955787@nixpkgs.nixlore.dev>
In-Reply-To: <589626@nixpkgs.nixlore.dev>
References: <589626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589626#issuecomment-7422955787
X-GitHub-Login: ismay-tue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless I'm overlooking something, bat seems to be missing from the dependencies in this PR.

[Upstream packaging guidelines](https://github.com/noctalia-dev/luciole/blob/main/PACKAGING.md) mention that https://github.com/noctalia-dev/luciole/blob/main/nix/package.nix is authoritative. This does contain bat, for instance.

Granted, it is optional. Just wondering if the upstream guidelines were considered for this PR.
