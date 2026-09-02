From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] pnpm_10_latest: init at 10.34.5, migrate consumers
Date: Wed, 02 Sep 2026 18:52:05 +0000
Message-ID: <558969.c5514695674@nixpkgs.nixlore.dev>
In-Reply-To: <558969@nixpkgs.nixlore.dev>
References: <558969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558969#issuecomment-5514695674
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are unable to bump the `pnpm_10` attribute as it may break out-of-tree packages. A way forward might be to introduce a new attribute for the newer pnpm version though :/
