From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.15.1 -> 10.17.0
Date: Sun, 14 Sep 2025 00:10:02 +0000
Message-ID: <442505.c3288986694@nixpkgs.nixlore.dev>
In-Reply-To: <442505@nixpkgs.nixlore.dev>
References: <442505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442505#issuecomment-3288986694
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gepbird have you tried `deploy` recently? [pnpm/pnpm#5315 (comment)](https://github.com/pnpm/pnpm/issues/5315#issuecomment-3288353034)

I just tried it with `vue-language-server`, it doesn't have the `injectWorkspacePackages: true` setting, so I ran with `--legacy` (full command is `pnpm deploy --offline --prod --filter language-server dist`) and got "ERR_PNPM_NO_OFFLINE_META  Failed to resolve typescript@* in package mirror /build/tmp.UzeNGefPhA/.cache/pnpm/metadata-v1.3/registry.npmjs.org/typescript.json". When I'll have more time, I'll try again with `injectWorkspacePackages: true`.
