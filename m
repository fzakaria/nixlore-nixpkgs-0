From: "sweenu" <sweenu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/n8n: fix eval error with default values
Date: Thu, 26 Feb 2026 09:19:03 +0000
Message-ID: <494127.r3859582605@nixpkgs.nixlore.dev>
In-Reply-To: <494127@nixpkgs.nixlore.dev>
References: <494127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494127#pullrequestreview-3859582605
X-GitHub-Login: sweenu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for the fix. I assumed the simple scenario was already tested, so I made my changes with confidence I shouldn't have had...

Two nixpkgs questions:
- When running `nixpkgs-review pr --package nixosTests.n8n 494127`, I'm getting:
```
--------- Report for 'x86_64-linux' ---------
1 package marked as broken and skipped:
nixosTests.n8n
```
Do you need to have something special configured on your host to run tests that way?
- Aren't all maintainers pinged on issues on the packages they maintain?

Reviewed-by: sweenu <sweenu@users.noreply.github.com>
