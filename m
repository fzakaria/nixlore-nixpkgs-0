From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_tracing: init at 0.1.3
Date: Tue, 10 Feb 2026 08:37:23 +0000
Message-ID: <488387.c3876160617@nixpkgs.nixlore.dev>
In-Reply-To: <488387@nixpkgs.nixlore.dev>
References: <488387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488387#issuecomment-3876160617
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a build failure for `postgresql18Packages.pg_tracing`. Maybe pg_tracing doesn't support PG18, yet? In that case it should be marked as broken for that version (see some other extensions for how).
