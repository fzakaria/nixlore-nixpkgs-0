From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_graphql: init at 1.5.12-unstable-2025-09-01
Date: Mon, 06 Oct 2025 13:43:15 +0000
Message-ID: <449134.r3304752846@nixpkgs.nixlore.dev>
In-Reply-To: <449134@nixpkgs.nixlore.dev>
References: <449134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449134#pullrequestreview-3304752846
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

the title prefix (in both commit and PR) must be the entire attrpath to the package, in this case: `postgresqlPackages.NAME` (probably, can't check without a repl). this way, reviewers and CI will know exactly what to review and build respectively
