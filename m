From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graalvmPackages.graalvm-ce-musl: remove assert
Date: Mon, 21 Jul 2025 15:53:07 +0000
Message-ID: <427179.c3097329574@nixpkgs.nixlore.dev>
In-Reply-To: <427179@nixpkgs.nixlore.dev>
References: <427179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427179#issuecomment-3097329574
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will fail with an "musl is not supported on this system" anyway

It doesn't look like `meta.platforms` is defined in this file, unless it is coming in from `args.meta`.

Should this PR be adding a default `meta.platforms` that can optionally be shadowed by `args.meta.platforms`?
