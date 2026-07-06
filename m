From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {redis,valkey}: move tests to passthru; valkey: disable flaky tests
Date: Mon, 06 Jul 2026 16:25:47 +0000
Message-ID: <538982.c4895153396@nixpkgs.nixlore.dev>
In-Reply-To: <538982@nixpkgs.nixlore.dev>
References: <538982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538982#issuecomment-4895153396
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We found out that one of Valkey's tests fails consistently, so we decided to disable it. (https://github.com/valkey-io/valkey/issues/4097)
