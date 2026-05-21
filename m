From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pnpm: 11.1.2 -> 11.3.0
Date: Thu, 21 May 2026 14:29:53 +0000
Message-ID: <522531.c4509263673@nixpkgs.nixlore.dev>
In-Reply-To: <522531@nixpkgs.nixlore.dev>
References: <522531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522531#issuecomment-4509263673
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what's the best way to disable it, but adding `pnpm config set minimum-release-age 0` to the config hook works (at least with `tests.pnpm.pnpm_11`).
The [docs](https://pnpm.io/settings#minimumreleaseage) doesn't say that 0 disables this entirely (only that 0 is the default value before pnpm 11).
