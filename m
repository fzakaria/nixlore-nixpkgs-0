From: "TuxCoder" <TuxCoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] bulwark: init at 1.9.0, nixos/bulwark: init, nixos/tests/bulwark: add bulwark test
Date: Mon, 01 Jun 2026 21:03:30 +0000
Message-ID: <504200.c4596499902@nixpkgs.nixlore.dev>
In-Reply-To: <504200@nixpkgs.nixlore.dev>
References: <504200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504200#issuecomment-4596499902
X-GitHub-Login: TuxCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello and thanks for this PR,

I tested it and faced a build error.
I think it is because of this commit: https://github.com/bulwarkmail/webmail/commit/628966d3b51968e45b10f833911c605238492c3c
with this patch it builds on my machine: https://github.com/tuxcoder/nixpkgs/commit/2639a6397ed3e04310c17cdd52b4584319811299
