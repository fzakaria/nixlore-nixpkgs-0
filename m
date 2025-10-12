From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresql{16,17}Packages.age: 1.5.0-rc0 -> 1.6.0-rc0
Date: Sun, 12 Oct 2025 20:10:45 +0000
Message-ID: <451417.c3395313367@nixpkgs.nixlore.dev>
In-Reply-To: <451417@nixpkgs.nixlore.dev>
References: <451417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451417#issuecomment-3395313367
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want throws to fail for what I'm implementing and thus can't really make use of `builtins.tryEval`.

The correct approach would probably be to not even expose this package in `postgresql18Packages` as it is currently not supported for that Postgres version. 

Also, the `meta.brocken` flag already tells people that it's broken, so they should not really ever get to see the error anyway.
