From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblockdev: make escrow optional, disable by default
Date: Sun, 06 Dec 2026 15:00:15 +0000
Message-ID: <597991.c7459472404@nixpkgs.nixlore.dev>
In-Reply-To: <597991@nixpkgs.nixlore.dev>
References: <597991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597991#issuecomment-7459472404
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libblockdev` is used only in `udisks2` and `blivet`, and `blivet` does not depend on `udisks2`. This means there isn't even a theoretical possibility for symbol collisions or such, at least for in-tree software. So overriding is very possible (in both directions, fwiw)
