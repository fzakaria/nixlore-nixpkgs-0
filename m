From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pnpm: Integrity Check Bypass via Missing Lockfile Integrity Field
Date: Fri, 26 Jun 2026 12:51:07 +0000
Message-ID: <535578.c4809739547@nixpkgs.nixlore.dev>
In-Reply-To: <535578@nixpkgs.nixlore.dev>
References: <535578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535578#issuecomment-4809739547
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Prior to 10.34.0 and 11.4.0, [...]

In unstable we are not affected with pnpm 10.34.0 and pnpm 11.8.0, on 26.05 pnpm 11.6.0 is unaffacted but pnpm 10.33.4 i affected. 25.11 is nearing EOL and we can't backport pnpm 10 changes there, pnpm 11 doesn't exist there.

This will be fixed by https://github.com/NixOS/nixpkgs/pull/527932, I'm running a review and will be merging it soon.
