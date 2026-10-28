From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aw-core: use peewee 3
Date: Wed, 28 Oct 2026 22:07:58 +0000
Message-ID: <577270.r5690338415@nixpkgs.nixlore.dev>
In-Reply-To: <577270@nixpkgs.nixlore.dev>
References: <577270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577270#pullrequestreview-5690338415
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Only unversioned attributes (e.g. `pydantic`, but not `pypdantic_1`) can be included in `dependencies`,  since due to `PYTHONPATH` limitations we can only ever support a single version for libraries  without running into duplicate module name conflicts.
