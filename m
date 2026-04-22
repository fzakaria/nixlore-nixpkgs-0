From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.53.0 -> 2.54.0
Date: Wed, 22 Apr 2026 11:38:10 +0000
Message-ID: <512021.r4154301207@nixpkgs.nixlore.dev>
In-Reply-To: <512021@nixpkgs.nixlore.dev>
References: <512021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512021#pullrequestreview-4154301207
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build on aarch64, including `passthru.tests` apart from the Buildbot test, has all passed; the missing Buildbot test is due to my aarch64 system not having kvm rather than any bug.

As I commented, I'd prefer to get someone to run some Darwin tests before merging, but I don't think we should wait indefinitely if that's not forthcoming.

Reviewed-by: me-and <me-and@users.noreply.github.com>
