From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix_2_3: drop and raise minver to 2.18
Date: Mon, 04 Aug 2025 17:26:50 +0000
Message-ID: <428076.c3151747909@nixpkgs.nixlore.dev>
In-Reply-To: <428076@nixpkgs.nixlore.dev>
References: <428076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428076#issuecomment-3151747909
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "if it's marked as insecure, it's not built by Hydra, and by this we cannot use it in CI" argument is a bit too absolute. It's not that all GH actions pipelines need to use c.n.o.

You could also have a static build, pull it from an older nixpkgs checkout, or pull it from another binary cache.
