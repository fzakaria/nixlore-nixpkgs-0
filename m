From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.tests.postgresql.postgresql-backup-all: fix random dump
Date: Sat, 23 Aug 2025 18:43:54 +0000
Message-ID: <433969.c3217251967@nixpkgs.nixlore.dev>
In-Reply-To: <433969@nixpkgs.nixlore.dev>
References: <433969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433969#issuecomment-3217251967
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That being said, if we're OK with "breaking" this promise and using the pgdumpOptions for the "all" case as well, I would like that more.

IMO it would be reasonable to break the promise as the likelihood of this causing a breakage is low.
