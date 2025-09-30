From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb-apache: 2.22.0 -> 2.22.1
Date: Tue, 30 Sep 2025 20:59:39 +0000
Message-ID: <447486.c3353789198@nixpkgs.nixlore.dev>
In-Reply-To: <447486@nixpkgs.nixlore.dev>
References: <447486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447486#issuecomment-3353789198
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is:

> evaluation warning: Is postgresql18Packages.timescaledb still broken?

That means the version number in `meta.broken` needs to be adjusted (after confirming that PG18 is still broken, indeed)
