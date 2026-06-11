From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: 0.18.1 -> 0.19.0
Date: Thu, 11 Jun 2026 02:44:01 +0000
Message-ID: <530032.c4676709776@nixpkgs.nixlore.dev>
In-Reply-To: <530032@nixpkgs.nixlore.dev>
References: <530032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530032#issuecomment-4676709776
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe [restic/restic#5767](https://github.com/restic/restic/issues/5767) / [restic/restic#21797](https://github.com/restic/restic/pull/21797) is breaking `restic.passthru.tests.restic`:

But the test doesn't use `--exclude-if-present`, does it?
