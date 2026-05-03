From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Sun, 03 May 2026 14:00:18 +0000
Message-ID: <509615.r4216388019@nixpkgs.nixlore.dev>
In-Reply-To: <509615@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#pullrequestreview-4216388019
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The last push reintroduced an older issue, `log` is `self.logger`, i.e. an instance of `AbstractLogger` and not a function.

Pushed a commit fixing this. No further problems found, approving.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
