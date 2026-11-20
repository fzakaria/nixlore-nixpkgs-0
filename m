From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.licenses: allow marking licenses as patent-encumbered
Date: Fri, 20 Nov 2026 11:00:27 +0000
Message-ID: <590298.r5991595157@nixpkgs.nixlore.dev>
In-Reply-To: <590298@nixpkgs.nixlore.dev>
References: <590298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590298#pullrequestreview-5991595157
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The license itself is free, software using it are maybe under a patent, but that issue also exists with lots of other license that we have in this license marked as free.

Also, others like the FSF, Fedora and Arch Linux also see this license as free.

Probably should have a separate way to indicate if a package is patent encumbered. Maybe a `licenses.needsPatentGrant` or a `meta.patent`?
