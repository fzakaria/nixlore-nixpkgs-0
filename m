From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sdl3: 3.2.20 -> 3.2.22; disable runtime library loading
Date: Tue, 02 Sep 2025 21:43:15 +0000
Message-ID: <439652.r3178217778@nixpkgs.nixlore.dev>
In-Reply-To: <439652@nixpkgs.nixlore.dev>
References: <439652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439652#pullrequestreview-3178217778
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM and all packages tests pass with x86_64-linux on my end as well. Thanks for getting rid of all this RPATH stuff too! It was a pain....

> dosbox fails to build due to linker errors

[It seems this is an existing failure](https://hydra.nixos.org/build/305746328)


> sdl3-imgage now has test fails

I'm not able to reproduce this one locally. Maybe it's a sandboxing issue?

Reviewed-by: getchoo <getchoo@users.noreply.github.com>
