From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.documentdb{,_distributed}: init at 0.108-0-unstable-2025-08-27
Date: Sat, 30 Aug 2025 19:52:55 +0000
Message-ID: <436566.r3171200065@nixpkgs.nixlore.dev>
In-Reply-To: <436566@nixpkgs.nixlore.dev>
References: <436566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436566#pullrequestreview-3171200065
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should split the commit to introduce (transitive) dependencies to `withPackages` in a separate PR, I think it makes sense to discuss and iterate that separately.

This PR can also use the new feature immediately in `postgresqlPackages.vectorchord` which depends on `postgresqlPackages.pgvector` as can be seen in its passthru test. Same for `pgvectorscale`, I think.
