From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] pnpm_10_latest: init at 10.34.5, migrate consumers
Date: Wed, 02 Sep 2026 20:26:32 +0000
Message-ID: <558969.c5515918541@nixpkgs.nixlore.dev>
In-Reply-To: <558969@nixpkgs.nixlore.dev>
References: <558969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558969#issuecomment-5515918541
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We are unable to bump the `pnpm_10` attribute as it may break out-of-tree packages. A way forward might be to introduce a new attribute for the newer pnpm version though :/

Would keeping pnpm_10 at 10.34.0 and adding pnpm_10_34_5 match what you had in mind?
Since marking pnpm_10 insecure would also make its in-tree consumers fail evaluation, would you prefer a complete in-tree migration to pnpm_10_34_5 in this PR, or a narrower split?
