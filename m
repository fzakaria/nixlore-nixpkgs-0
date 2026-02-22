From: "angus-g" <angus-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tiledb: fix build on darwin; libpqxx: use lib.meta.availableOn to only run tests when supported
Date: Sun, 22 Feb 2026 21:27:56 +0000
Message-ID: <491215.c3941741564@nixpkgs.nixlore.dev>
In-Reply-To: <491215@nixpkgs.nixlore.dev>
References: <491215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491215#issuecomment-3941741564
X-GitHub-Login: angus-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> tiledb failed to evaluate on darwin cause libpqxx was broken

Ah yeah true, I just allowed broken packages because I wanted to plough ahead with this. Although, it looks like the underlying issue for the postgresql tests https://github.com/NixOS/nix/issues/12548 is fixed via https://github.com/NixOS/nix/pull/14459 so maybe it could be unmarked broken and allow darwin stuff to continue? I don't really know how to untangle all these things and get started on it though.
