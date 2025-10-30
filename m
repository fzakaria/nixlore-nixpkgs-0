From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.attrsets.getOutput: return package as-is when output is missing
Date: Thu, 30 Oct 2025 06:06:36 +0000
Message-ID: <456905.c3466252866@nixpkgs.nixlore.dev>
In-Reply-To: <456905@nixpkgs.nixlore.dev>
References: <456905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456905#issuecomment-3466252866
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<del>

> mplementation quirk of mkDerivation relying on getDev ... stdenv.mkDerivation prefers the dev output

Like, yes.

</del>

Point being, I'm struggling to judge that `getOutput` not setting `outputSpecified` is inherently less or more meaningful than `getOutput` setting it to an arbitrary fallback. It well may be that I use `getOutput` expecting it to prevent propagation, and I don't use `p.foo` because I don't expect `foo` is guaranteed to not have been removed by `overrideAttrs`
