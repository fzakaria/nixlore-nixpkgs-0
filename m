From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivan: 059-unstable-2025-02-20 -> 059-unstable-2026-10-15
Date: Tue, 13 Oct 2026 14:29:18 +0000
Message-ID: <573510.r5505128830@nixpkgs.nixlore.dev>
In-Reply-To: <573510@nixpkgs.nixlore.dev>
References: <573510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573510#pullrequestreview-5505128830
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Uh oh - this builds, launches, but as soon as you start a new game and then click with your mouse, it segfaults. This isn't good... Afaict mouse isn't really a necessary input device, but this is still not *good*. Not sure if a packaging issue or upstream bug, but i don't think i can merge this in that state...
