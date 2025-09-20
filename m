From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: disable AWS if not available on the host platform
Date: Sat, 20 Sep 2025 22:31:43 +0000
Message-ID: <442710.r3249302407@nixpkgs.nixlore.dev>
In-Reply-To: <442710@nixpkgs.nixlore.dev>
References: <442710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442710#pullrequestreview-3249302407
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm not on the Lix team, but it's the same code that `nix` uses, for the same reason (big-endian is not supported by the AWS stuff):

https://github.com/NixOS/nixpkgs/blob/8eaee110344796db060382e15d3af0a9fc396e0e/pkgs/tools/package-management/nix/common-meson.nix#L67-L72

…so seems fine to me.

Reviewed-by: OPNA2608 <OPNA2608@users.noreply.github.com>
