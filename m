From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pkgs/development/compilers/llvm:_add_replacemen?= =?utf-8?q?t_entrypoint_using_mak=E2=80=A6?=
Date: Mon, 01 Sep 2025 16:51:10 +0000
Message-ID: <436350.c3242918903@nixpkgs.nixlore.dev>
In-Reply-To: <436350@nixpkgs.nixlore.dev>
References: <436350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436350#issuecomment-3242918903
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would really like to see this down to 0 rebuilds. For a PR like this, every rebuild is a regression that we need to figure out. Even if the refactor uncovers previously‐incorrect behaviour or things that can be improved, it’s better to do those separately so that we can demonstrate that we can achieve the same behaviour through nicer mechanism without affecting the jobset (and avoid expensive rebuilds, in the case of ROCm). Can it not be minimized just by adjusting the overrides in the ROCm tree?

Definite +1 for using a proper scope here in general though.
