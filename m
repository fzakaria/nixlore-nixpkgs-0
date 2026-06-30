From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] rundeck: 5.20.1 -> 6.0.0
Date: Tue, 30 Jun 2026 20:34:37 +0000
Message-ID: <536997.r4603909276@nixpkgs.nixlore.dev>
In-Reply-To: <536997@nixpkgs.nixlore.dev>
References: <536997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536997#pullrequestreview-4603909276
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Seems fine, major version but the only potential BC I see in the release notes is the change in the supported versions of Java runtime which is not really for nixpkgs/NixOS users.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 536997`
Commit: `85c93693f84a0d89d5913824c75e258fc7cca3fb`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rundeck

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
