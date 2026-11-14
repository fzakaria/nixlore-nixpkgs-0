From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.etesync: use peewee_3
Date: Sat, 14 Nov 2026 21:02:47 +0000
Message-ID: <584943.r5907143881@nixpkgs.nixlore.dev>
In-Reply-To: <584943@nixpkgs.nixlore.dev>
References: <584943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584943#pullrequestreview-5907143881
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> Only unversioned attributes (e.g. `pydantic`, but not `pypdantic_1`) can be included in `dependencies`, since due to `PYTHONPATH` limitations we can only ever support a single version for libraries without running into duplicate module name conflicts.
