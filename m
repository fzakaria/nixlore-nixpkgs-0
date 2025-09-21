From: "imatpot" <imatpot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperglot: init at 0.7.3
Date: Sun, 21 Sep 2025 02:16:28 +0000
Message-ID: <444808.c3315441055@nixpkgs.nixlore.dev>
In-Reply-To: <444808@nixpkgs.nixlore.dev>
References: <444808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444808#issuecomment-3315441055
X-GitHub-Login: imatpot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running command `hyperglot` produces `ModuleNotFoundError: No module named 'uharfbuzz._harfbuzz'`.

strange, it works fine for me, at least when i `nix-build` it and run `result/bin/hyperglot some/font/path.ttf`. is there a different way of running it? `uharfbuzz` is listed as a dependency so i'm not sure what could be causing this
