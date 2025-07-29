From: "linuxmobile" <linuxmobile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.3.58 -> 0.3.80
Date: Tue, 29 Jul 2025 15:59:36 +0000
Message-ID: <429273.c3133144978@nixpkgs.nixlore.dev>
In-Reply-To: <429273@nixpkgs.nixlore.dev>
References: <429273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429273#issuecomment-3133144978
X-GitHub-Login: linuxmobile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try installing the node modules with `bun i --filter=opencode`, then run `opencode` using `bun run packages/opencode/src/index.ts`. This should result in a missing dependency error.

Yes, you're right. With this "way" isn't working:

```bash
    bun run packages/opencode/src/index.ts
error: Cannot find module '@octokit/rest' from '/tmp/opencode/packages/opencode/src/cli/cmd/github.ts'
```
