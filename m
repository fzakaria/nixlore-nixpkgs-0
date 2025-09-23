From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/config/lix: init
Date: Tue, 23 Sep 2025 08:27:48 +0000
Message-ID: <445223.c3322932445@nixpkgs.nixlore.dev>
In-Reply-To: <445223@nixpkgs.nixlore.dev>
References: <445223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445223#issuecomment-3322932445
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> With this approach we get to build those packages ourselves, right?

As long as the overrides are identical then Hydra will still cache them when they're built as part of the Lix package set.

> so they can serve as the backend for this NixOS overlay

Agreed, would be nice to minimize the code duplication. It'd make future maintenance easier too.
