From: "42LoCo42" <42LoCo42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-tuwunel: fix gcc & rustc leaking into closure
Date: Mon, 17 Nov 2025 08:33:09 +0000
Message-ID: <462394.c3540545829@nixpkgs.nixlore.dev>
In-Reply-To: <462394@nixpkgs.nixlore.dev>
References: <462394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462394#issuecomment-3540545829
X-GitHub-Login: 42LoCo42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, I also see `/nix/store/x8mydcgbry214s802nzvy7fdljx404ym-gcc-wrapper-14.3.0/bin/cc` in there. Does it make sense to `remove-references-to` this as well?

Good catch, that should work too.
