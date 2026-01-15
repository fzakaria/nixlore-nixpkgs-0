From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/pinned:update
Date: Thu, 15 Jan 2026 12:55:38 +0000
Message-ID: <480141.c3754645430@nixpkgs.nixlore.dev>
In-Reply-To: <480141@nixpkgs.nixlore.dev>
References: <480141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480141#issuecomment-3754645430
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval report LGTM: https://github.com/NixOS/nixpkgs/actions/runs/21031311391?pr=480141#summary-60468411383

The last update (https://github.com/NixOS/nixpkgs/pull/464869) showed [slightly faster numbers](https://github.com/NixOS/nixpkgs/actions/runs/19665680223/attempts/1#summary-56323267867), implying Nixpkgs itself has grown slower in the last two months, although GHA's performance at the time is also a variable when comparing against the last bump.

The real purpose of the report is to compare how different versions of nix handle the _current_ evaluation. In this regard, we can see `nixVersions.git` and `nixVersions.nix_2_32` in the lead for linux, although `nixVersions.nix_2_31` is slightly faster on darwin. Recent lix versions have comparable performance, except on x86_64-linux.
