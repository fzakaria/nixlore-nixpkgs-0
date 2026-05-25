From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] speed-cloudflare-cli: 2.0.3-unstable-2024-05-15 -> 2.0.3-unstable-2025-07-31
Date: Mon, 25 May 2026 15:29:48 +0000
Message-ID: <515616.c4535392543@nixpkgs.nixlore.dev>
In-Reply-To: <515616@nixpkgs.nixlore.dev>
References: <515616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515616#issuecomment-4535392543
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does this work? i'd expect more node_modules given that package lock

```
results/speed-cloudflare-cli-x86_64-linux/bin/speed-cloudflare-cli
results/speed-cloudflare-cli-x86_64-linux/lib/node_modules/speed-cloudflare-cli/.editorconfig
results/speed-cloudflare-cli-x86_64-linux/lib/node_modules/speed-cloudflare-cli/.eslintrc.json
results/speed-cloudflare-cli-x86_64-linux/lib/node_modules/speed-cloudflare-cli/CONTRIBUTING.md
results/speed-cloudflare-cli-x86_64-linux/lib/node_modules/speed-cloudflare-cli/LICENSE
results/speed-cloudflare-cli-x86_64-linux/lib/node_modules/speed-cloudflare-cli/Makefile
results/speed-cloudflare-cli-x86_64-linux/lib/node_modules/speed-cloudflare-cli/README.md
results/speed-cloudflare-cli-x86_64-linux/lib/node_modules/speed-cloudflare-cli/chalk.js
results/speed-cloudflare-cli-x86_64-linux/lib/node_modules/speed-cloudflare-cli/cli.js
results/speed-cloudflare-cli-x86_64-linux/lib/node_modules/speed-cloudflare-cli/lib.js
results/speed-cloudflare-cli-x86_64-linux/lib/node_modules/speed-cloudflare-cli/node_modules/.package-lock.json
results/speed-cloudflare-cli-x86_64-linux/lib/node_modules/speed-cloudflare-cli/package.json
results/speed-cloudflare-cli-x86_64-linux/lib/node_modules/speed-cloudflare-cli/stats.js
results/speed-cloudflare-cli-x86_64-linux/lib/node_modules/speed-cloudflare-cli/test/cli.test.js
results/speed-cloudflare-cli-x86_64-linux/lib/node_modules/speed-cloudflare-cli/test/mocks.js
results/speed-cloudflare-cli-x86_64-linux/lib/node_modules/speed-cloudflare-cli/test/stats.test.js
```
