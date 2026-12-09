From: "cvengler" <cvengler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-26.11] unbound: 1.26.2 -> 1.26.3
Date: Wed, 09 Dec 2026 22:36:21 +0000
Message-ID: <599966.r6270513173@nixpkgs.nixlore.dev>
In-Reply-To: <599966@nixpkgs.nixlore.dev>
References: <599966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599966#pullrequestreview-6270513173
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Cherry-picked it onto `nixos-26.11` and grafted `unbound-with-systemd` with it. Works fine though I have tested it on an unstable system and only in the unbound.service.

Reviewed-by: cvengler <cvengler@users.noreply.github.com>
