From: "lucperkins" <lucperkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_search: init at 0.19.5
Date: Mon, 10 Nov 2025 17:18:48 +0000
Message-ID: <460095.c3512983357@nixpkgs.nixlore.dev>
In-Reply-To: <460095@nixpkgs.nixlore.dev>
References: <460095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460095#issuecomment-3512983357
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wolfgangwalther Hmmm, I'm not sure why it'd be trying to build for Postgres 18, as it's not in the feature list: https://github.com/paradedb/paradedb/blob/v0.19.5/pg_search/Cargo.toml#L12-L17.
