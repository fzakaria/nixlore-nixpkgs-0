From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-mcp: 0.6.0 -> 0.7.3
Date: Mon, 13 Jul 2026 17:10:51 +0000
Message-ID: <541526.c4960591693@nixpkgs.nixlore.dev>
In-Reply-To: <541526@nixpkgs.nixlore.dev>
References: <541526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541526#issuecomment-4960591693
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### `aarch64-darwin` (sandbox = relaxed)
> ❌ 1 package failed to build:

Addressed in a9be645aea36 by allowing local networking in the Darwin sandbox, which the upstream tests need for their loopback mock servers. The failing report above is for the previous head, 68b0c59c9f29.
