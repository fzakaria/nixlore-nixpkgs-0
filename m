From: "makeev" <makeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alphai-tui: init at 0.36.0
Date: Tue, 29 Sep 2026 08:33:20 +0000
Message-ID: <562488.c5886615437@nixpkgs.nixlore.dev>
In-Reply-To: <562488@nixpkgs.nixlore.dev>
References: <562488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562488#issuecomment-5886615437
X-GitHub-Login: makeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review! Both suggestions are in d45ebd5: the package now tracks 0.26.0 (released today), and `description` is down to "Bloomberg-style stock dashboard for the terminal" with the feature list moved to `longDescription`. Rebuilt on aarch64-linux: 394 tests pass, `--version` reports 0.26.0, nixfmt is clean.
