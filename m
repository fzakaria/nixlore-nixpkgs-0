From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: set pname
Date: Sat, 07 Feb 2026 11:07:50 +0000
Message-ID: <486378.c3864205541@nixpkgs.nixlore.dev>
In-Reply-To: <486378@nixpkgs.nixlore.dev>
References: <486378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486378#issuecomment-3864205541
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Arguably a wrapped php (or postgresql, I came from that PR), which includes non-core-plugins should *not* be matched as "php" ("postgresql"), because it is not the same thing. As long as we have the unwrapped package exposed as well, which will be used to track this in other platforms, I think we'd be fine to just use the full non-version parts for `pname`, so `php-with-extensions` / `postgresql-and-plugins`.
