From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/packages-info: pre-evaluate output paths
Date: Sat, 28 Feb 2026 14:25:54 +0000
Message-ID: <487944.c3977236494@nixpkgs.nixlore.dev>
In-Reply-To: <487944@nixpkgs.nixlore.dev>
References: <487944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487944#issuecomment-3977236494
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RAM usage will be quite high now.  Roughly 60G after this PR, I'd say.  (multiple of what it is)  So if we do this, we certainly need that big-parallel flag.  Also the total runtime increases to a multiple (of the 1 minute it was) and the `packages.json.br` bumps from 9.1 to 23.0 MiB.

I'd at least /cc @k900 for relations to PR #306095
