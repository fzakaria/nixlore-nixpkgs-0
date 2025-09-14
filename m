From: "wrvsrx" <wrvsrx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claude-code-router: init at 1.0.43
Date: Sun, 14 Sep 2025 10:30:31 +0000
Message-ID: <436853.r3221977557@nixpkgs.nixlore.dev>
In-Reply-To: <436853@nixpkgs.nixlore.dev>
References: <436853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436853#pullrequestreview-3221977557
X-GitHub-Login: wrvsrx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

`claude-code-router` use pnpm to package itself. You should use `pnpm.configHook` to get dependency rather than creating package-lock.json manually.

You can check [my packaging of claude-code-router in nur](https://github.com/wrvsrx/nur-packages/blob/0a1426ed97133b888851a30b831bf3bd2bee891d/pkgs/claude-code-router/default.nix) for example.
