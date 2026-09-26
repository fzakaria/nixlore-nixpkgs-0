From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chocolatey: init at 2.7.2
Date: Sat, 26 Sep 2026 09:25:18 +0000
Message-ID: <522770.c5845005937@nixpkgs.nixlore.dev>
In-Reply-To: <522770@nixpkgs.nixlore.dev>
References: <522770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522770#issuecomment-5845005937
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Withdrawing pending a real workflow test.

Upstream does document Mono usage on Linux/macOS, so "Windows-only" would not be an accurate reason to reject this — but the PR only demonstrates `choco --version`. The paths the mutable-copy wrapper exists for (`choco pack`, installing a locally built `.nupkg`) were never exercised, and a version print alone does not justify a new package plus wrapper.

Reopen with end-to-end evidence — e.g. `choco pack` followed by `choco install` of the locally built package — if I pick this back up.

Withdrawal comment drafted with AI assistance (OpenCode / MiMo).
