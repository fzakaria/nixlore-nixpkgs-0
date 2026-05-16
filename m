From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_duckdb: init at 1.1.1
Date: Sat, 16 May 2026 18:17:35 +0000
Message-ID: <520706.c4467724021@nixpkgs.nixlore.dev>
In-Reply-To: <520706@nixpkgs.nixlore.dev>
References: <520706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520706#issuecomment-4467724021
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `curl` is a "proper" dependency, which is not just brought along whenever postgresql needs it. Since PG < 18 does not have curl as build input, these are failing right now. So that needs to be added manually to buildInputs again.

Darwin still looks like it will fail - the PG18 build on darwin also fails. Haven't looker closer, yet.
