From: "kinkou" <kinkou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.pg_duckdb: init at 1.1.1
Date: Sun, 17 May 2026 04:04:34 +0000
Message-ID: <520706.c4469266278@nixpkgs.nixlore.dev>
In-Reply-To: <520706@nixpkgs.nixlore.dev>
References: <520706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520706#issuecomment-4469266278
X-GitHub-Login: kinkou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like `curl` is a "proper" dependency, which is not just brought along whenever postgresql needs it. Since PG < 18 does not have curl as build input, these are failing right now. So that needs to be added manually to buildInputs again.
>
> Darwin still looks like it will fail - the PG18 build on darwin also fails. Haven't looker closer, yet.

@wolfgangwalther Please check when you have time. I was able to build and hand-test the extension on both linux and darwin arm64.
