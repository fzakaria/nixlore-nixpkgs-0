From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webeep-sync: init at 1.0.3-unstable-2024-04-30
Date: Sun, 29 Mar 2026 11:37:21 +0000
Message-ID: <501366.r4026643994@nixpkgs.nixlore.dev>
In-Reply-To: <501366@nixpkgs.nixlore.dev>
References: <501366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501366#pullrequestreview-4026643994
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your contribution!

Currently this package fails to build for me:
```console
webeep-sync-pnpm-deps> Running phase: installPhase
webeep-sync-pnpm-deps> /build /build/source
webeep-sync-pnpm-deps> /build/source
webeep-sync-pnpm-deps>  WARN  using --force I sure hope you know what you are doing
webeep-sync-pnpm-deps>  WARN  Ignoring not compatible lockfile at /build/source/pnpm-lock.yaml
webeep-sync-pnpm-deps>  ERR_PNPM_NO_LOCKFILE  Cannot install with "frozen-lockfile" because pnpm-lock.yaml is absent
webeep-sync-pnpm-deps>
webeep-sync-pnpm-deps> Note that in CI environments this setting is true by default. If you still need to run install in such cases, use "pnpm install --no-frozen-lockfile"
```

Recently upstream made some changes, including pnpm lockfile updates. Perhaps we can use a newer pnpm?
