From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buck2: 2026-04-15 -> 2026-07-15
Date: Thu, 14 May 2026 12:01:42 +0000
Message-ID: <517126.c4450472809@nixpkgs.nixlore.dev>
In-Reply-To: <517126@nixpkgs.nixlore.dev>
References: <517126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517126#issuecomment-4450472809
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment, r-ryantm doesn't update buck2 because the full version string isn't found in `hashes.json` (https://github.com/nix-community/nixpkgs-update/issues/539).

Since I also can't seem to find an explicit mention of buck2 being unstable in the docs anymore, should we just remove the `unstable-` prefix?
