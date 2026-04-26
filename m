From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xsimd: 13.2.0 -> 14.2.0
Date: Sun, 26 Apr 2026 20:32:38 +0000
Message-ID: <472110.c4322938895@nixpkgs.nixlore.dev>
In-Reply-To: <472110@nixpkgs.nixlore.dev>
References: <472110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472110#issuecomment-4322938895
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current `fetchpatch` call refers to the merge commit of upstream's [xtensor-stack/xsimd#1241](https://github.com/xtensor-stack/xsimd/pull/1241) PR which includes the upstream commit [xtensor-stack/xsimd@233b2de](https://github.com/xtensor-stack/xsimd/commit/233b2def085632c5f2b809c30a572aaa5a30de29) . Note that I tested the current state of the PR merge upon branch `master`, also on `aarch64-linux` and `aarch64-darwin`.

Maybe I'm blind but I don't that's true? The hash isn't referring to a merge commit, and when I open the URL (https://github.com/xtensor-stack/xsimd/commit/0b97964a6561eba91ca07fefbeb19196cab7cb44.patch) to check the patch content, it doesn't include https://github.com/xtensor-stack/xsimd/commit/233b2def085632c5f2b809c30a572aaa5a30de29
