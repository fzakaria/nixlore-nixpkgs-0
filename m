From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snowflake-cli: check phase fails against typer 0.25 / click 8.3 / pydantic 2.13
Date: Tue, 21 Jul 2026 17:31:08 +0000
Message-ID: <543941.c5037075119@nixpkgs.nixlore.dev>
In-Reply-To: <543941@nixpkgs.nixlore.dev>
References: <543941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543941#issuecomment-5037075119
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll review latest versions of `snowflake-cli` and `snowflake-connector-python` packages. There's always going to be some `snow` tests which do stuff in Snowflake and are just incompatible with the nix sandbox. Good time to also review all past disabled tests.
