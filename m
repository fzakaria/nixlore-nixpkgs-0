From: "sedlund" <sedlund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rgrc: 0.6.20 -> 0.6.30
Date: Sat, 29 Aug 2026 16:31:23 +0000
Message-ID: <557717.r5058610241@nixpkgs.nixlore.dev>
In-Reply-To: <557717@nixpkgs.nixlore.dev>
References: <557717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557717#pullrequestreview-5058610241
X-GitHub-Login: sedlund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Codex:
• Tested the cached nixpkgs-update build for rgrc 0.6.30.

  PASS:
  - Binary exists and runs
  - `rgrc --version` reports 0.6.30
  - `rgrc --help` succeeds
  - `-c conf.df` works with piped input
  - `-c conf.df COMMAND` exec mode works

Verified: @sedlund

Reviewed-by: sedlund <sedlund@users.noreply.github.com>
