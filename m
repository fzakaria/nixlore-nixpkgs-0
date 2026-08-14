From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rtmpdump, tinyalsa, libnice: adopt and fix packaging issues
Date: Fri, 14 Aug 2026 14:41:10 +0000
Message-ID: <551819.r4937840305@nixpkgs.nixlore.dev>
In-Reply-To: <551819@nixpkgs.nixlore.dev>
References: <551819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551819#pullrequestreview-4937840305
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Overall looks quite nice, a lot of subtle improvements. Update scripts could be nice (especially on the unstable thing), and flipping a condition instead of removing it doesn't sit right with me. I know gobj introspection is a mess, so you get those comments too. I am looking forward to seeing this land, but needs some more work imo.

Builds and tests all seem to work fine, outputs and pkg config files look like they work across the systems i tested (`x86_64-linux`, `aarch64-linux`, `pkgsCross.aarch64-multiplatform`, `pkgsi686Linux`)
