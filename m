From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-tuwunel: 1.7.1 -> 1.8.0
Date: Tue, 30 Jun 2026 19:53:20 +0000
Message-ID: <537093.c4847399815@nixpkgs.nixlore.dev>
In-Reply-To: <537093@nixpkgs.nixlore.dev>
References: <537093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537093#issuecomment-4847399815
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes look good.  Thank you!

I rebased on top of #528878 (which was just merged) and deployed to my ARM64 server.  Everything seems to work fine.

Changelog: https://github.com/matrix-construct/tuwunel/releases/tag/v1.8.0

Notably, "the first 1.8.0 boot on an existing database performs a one-time timestamp-index rebuild from pduid_pdu, which lengthens first startup on large instances".  On my very tiny instance, this took 6s on the first start and 1s on the second.
