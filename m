From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clice: init at 0-unstable-2026-07-22
Date: Sun, 11 Oct 2026 14:12:45 +0000
Message-ID: <544899.c6109914089@nixpkgs.nixlore.dev>
In-Reply-To: <544899@nixpkgs.nixlore.dev>
References: <544899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544899#issuecomment-6109914089
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing — the core blocker remains the prebuilt clice-llvm pieces, which can't be reproduced from source within nixpkgs, and the upstream release story hasn't changed (the original package request #371320 was closed as well). Happy to revisit if upstream starts tagging releases that make the LLVM pieces buildable.
