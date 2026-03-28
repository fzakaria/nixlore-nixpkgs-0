From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: 4.28 -> 4.29
Date: Sat, 28 Mar 2026 23:32:42 +0000
Message-ID: <504437.c4149025366@nixpkgs.nixlore.dev>
In-Reply-To: <504437@nixpkgs.nixlore.dev>
References: <504437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504437#issuecomment-4149025366
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks — I'm planning to decouple `leanPackages.lean4` from `pkgs.lean4` in a follow-up so the package set manages its own toolchain version ([context](https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4122521398)). Once that's in, `pkgs.lean4` can track latest without affecting `leanPackages`.
