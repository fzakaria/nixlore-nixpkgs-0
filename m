From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb-apache: 2.22.0 -> 2.22.1
Date: Tue, 30 Sep 2025 21:05:10 +0000
Message-ID: <447486.c3353803913@nixpkgs.nixlore.dev>
In-Reply-To: <447486@nixpkgs.nixlore.dev>
References: <447486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447486#issuecomment-3353803913
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a warning and warnings break Eval, but only in CI, not for nixpkgs-review. If we don't fix it, this will be broken on every other PR.
