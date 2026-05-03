From: "jonscoresby" <jonscoresby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fulcrum: 1.12.0.1 -> 2.1.0
Date: Sun, 03 May 2026 20:42:00 +0000
Message-ID: <516032.c4367128628@nixpkgs.nixlore.dev>
In-Reply-To: <516032@nixpkgs.nixlore.dev>
References: <516032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516032#issuecomment-4367128628
X-GitHub-Login: jonscoresby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI — Fulcrum 2.0 changed its database format. If run against an existing v1.x database without the `--db-upgrade` flag it refuses to start; the upgrade takes around an hour on Bitcoin mainnet. I only updated the package and didn't touch the NixOS module. First-time contributor so I'm not sure how this kind of thing is typically handled.
