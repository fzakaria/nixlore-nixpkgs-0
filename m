From: "joslynesser" <joslynesser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spacetimedb: 1.2.0 -> 1.3.0
Date: Mon, 18 Aug 2025 19:38:18 +0000
Message-ID: <434800.c3198168196@nixpkgs.nixlore.dev>
In-Reply-To: <434800@nixpkgs.nixlore.dev>
References: <434800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434800#issuecomment-3198168196
X-GitHub-Login: joslynesser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed the most recent automated run by the bot failed (https://r.ryantm.com/log/spacetimedb/2025-08-10.log) due to an unfree license error, even though the run did specify `allowUnfree = true` as shown in the raw build command:

`Raw command: nix-build --option sandbox true --arg config "{ allowBroken = true; allowUnfree = true; allowAliases = false; }" --arg overlays "[ ]" -A spacetimedb`

Went ahead and did a manual version bump here to see if we get better test results now.
