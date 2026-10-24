From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastmcp-slim: use mcp_1
Date: Sat, 24 Oct 2026 21:18:31 +0000
Message-ID: <577109.c6389659222@nixpkgs.nixlore.dev>
In-Reply-To: <577109@nixpkgs.nixlore.dev>
References: <577109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577109#issuecomment-6389659222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Only unversioned attributes (e.g. `pydantic`, but not `pypdantic_1`) can be included in `dependencies`, since due to `PYTHONPATH` limitations we can only ever support a single version for libraries without running into duplicate module name conflicts.

That is caught by a hook if it ever happens, so this is rather safe to do and the rules do not match the current tooling we have and just create uncessary churn.
