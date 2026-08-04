From: "TheRobot2105" <TheRobot2105@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.mkhl.shfmt: do not set default `shfmt` path
Date: Tue, 04 Aug 2026 09:12:25 +0000
Message-ID: <549057.c5176950868@nixpkgs.nixlore.dev>
In-Reply-To: <549057@nixpkgs.nixlore.dev>
References: <549057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549057#issuecomment-5176950868
X-GitHub-Login: TheRobot2105
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If i understand it correctly.

If for example a nix dev shell provides a specific `shfmt` version that is needed for that project and you use the vscode extension provided by nixpkgs with the hardcoded path to the nixpkgs version of `shfmt` it could for example format wrong because its the wrong version.

If there is no value set it searches `PATH` for the executable and finds the one provided by the nix dev shell and works correctly.

Thats my understanding of the problem.
