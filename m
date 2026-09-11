From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] pnpm_10_latest: init at 10.34.5, migrate consumers
Date: Fri, 11 Sep 2026 10:51:49 +0000
Message-ID: <558969.r5177848029@nixpkgs.nixlore.dev>
In-Reply-To: <558969@nixpkgs.nixlore.dev>
References: <558969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558969#pullrequestreview-5177848029
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is essentially a backport of https://github.com/NixOS/nixpkgs/pull/525381 and https://github.com/NixOS/nixpkgs/pull/540434 which didn't get backported due to only build failures. This PR doesn't create new failures, `minitube` and `documenso` were already failing.

Can you split the init change and the migration change to 2 commits?
