From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snowflake-cli: add missing dependency click
Date: Tue, 10 Nov 2026 03:23:57 +0000
Message-ID: <585769.c6758070224@nixpkgs.nixlore.dev>
In-Reply-To: <585769@nixpkgs.nixlore.dev>
References: <585769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585769#issuecomment-6758070224
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While the package does build, it is not working:

```
❯ ./result/bin/snow --version

An unexpected exception occurred. Use --debug option to see the traceback. Exception message:

There is no active click context.

❯ ./result/bin/snow sql

An unexpected exception occurred. Use --debug option to see the traceback. Exception message:

There is no active click context.

❯ ./result/bin/snow connection test

An unexpected exception occurred. Use --debug option to see the traceback. Exception message:

There is no active click context.
```

I'll rebase my changes and create a PR.
