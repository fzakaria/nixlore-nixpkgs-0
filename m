From: "toyboot4e" <toyboot4e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] online-judge-verify-helper: remove from python3Packages
Date: Sat, 30 May 2026 08:26:17 +0000
Message-ID: <451268.c4582267424@nixpkgs.nixlore.dev>
In-Reply-To: <451268@nixpkgs.nixlore.dev>
References: <451268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451268#issuecomment-4582267424
X-GitHub-Login: toyboot4e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you. I've applied your suggestions and rebased onto `origin/master`. The encouraged force-push erased the history though..

Tested:

- [x] `nix-build -A online-judge-verify-helper` on NixOS (`x86_64-linux`)
- [x] The binary works
- [x] `nixpkgs-review rev HEAD`
