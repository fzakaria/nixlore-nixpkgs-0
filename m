From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace "yes" else "no" usages to lib.boolToYesNo
Date: Tue, 28 Oct 2025 16:33:23 +0000
Message-ID: <442387.c3457412270@nixpkgs.nixlore.dev>
In-Reply-To: <442387@nixpkgs.nixlore.dev>
References: <442387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442387#issuecomment-3457412270
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there something else needed to merge this?

What helps me merge is some evidence (using `nixpkgs-review pr xxx -a nixosTests.yyy`) that the NixOS portions specifically aren't a regression. In general I don't merge things under `nixos/` because it's quite difficult to spot even typos and the rebuild count doesn't help me.
