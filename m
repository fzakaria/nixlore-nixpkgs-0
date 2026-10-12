From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snowflake-connector-python: unbreak python3.14
Date: Mon, 12 Oct 2026 17:51:57 +0000
Message-ID: <573290.c6129623294@nixpkgs.nixlore.dev>
In-Reply-To: <573290@nixpkgs.nixlore.dev>
References: <573290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573290#issuecomment-6129623294
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 573290`
Commit: [`9b8ed72c611714ade97291aad1c21b77b9eab11e`](https://github.com/NixOS/nixpkgs/commit/9b8ed72c611714ade97291aad1c21b77b9eab11e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b8ed72c611714ade97291aad1c21b77b9eab11e..pull/573290/head))
Merge: [`f9d5881ae1ace340eb3e58a7b17b114ba68c5aaf`](https://github.com/NixOS/nixpkgs/commit/f9d5881ae1ace340eb3e58a7b17b114ba68c5aaf)

Triggered by @Letgamer (62446107)
Logs: https://github.com/Letgamer/nixpkgs-review-gha/actions/runs/38285843536/attempts/1

---
### `x86_64-linux`
:x: 1 package failed to build:

- snowflake-cli
:white_check_mark: 7 packages built:

- python313Packages.snowflake-connector-python
- python313Packages.snowflake-sqlalchemy
- python313Packages.snowflake-core
- python313Packages.dbt-snowflake
- python314Packages.snowflake-connector-python
- python314Packages.snowflake-core
- python314Packages.snowflake-sqlalchemy

---
### `aarch64-linux`
:x: 1 package failed to build:

- snowflake-cli
:white_check_mark: 7 packages built:

- python313Packages.snowflake-connector-python
- python313Packages.dbt-snowflake
- python313Packages.snowflake-core
- python313Packages.snowflake-sqlalchemy
- python314Packages.snowflake-connector-python
- python314Packages.snowflake-sqlalchemy
- python314Packages.snowflake-core

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- snowflake-cli
:white_check_mark: 7 packages built:

- python313Packages.dbt-snowflake
- python313Packages.snowflake-connector-python
- python313Packages.snowflake-core
- python313Packages.snowflake-sqlalchemy
- python314Packages.snowflake-connector-python
- python314Packages.snowflake-core
- python314Packages.snowflake-sqlalchemy
