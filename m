From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] pnpm_10_latest: init at 10.34.5, migrate consumers
Date: Sat, 05 Sep 2026 05:46:29 +0000
Message-ID: <558969.c5549765581@nixpkgs.nixlore.dev>
In-Reply-To: <558969@nixpkgs.nixlore.dev>
References: <558969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558969#issuecomment-5549765581
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe an ugly but functional name would be `pnpm_10_latest`? And yes, I would like to migrate all pacakges to this new attribute where possible :D

I implemented the split as suggested: `pnpm_10` stays at 10.34.0 and is marked insecure, `pnpm_10_latest` provides 10.34.5, and the in-tree consumers were migrated where possible.
Does this match what you had in mind?
