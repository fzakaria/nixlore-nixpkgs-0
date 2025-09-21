From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] treewide: Fix passthru.updateScripts of NGI-maintained derivations
Date: Sun, 21 Sep 2025 02:37:37 +0000
Message-ID: <444745.c3315449579@nixpkgs.nixlore.dev>
In-Reply-To: <444745@nixpkgs.nixlore.dev>
References: <444745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444745#issuecomment-3315449579
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding the failing nix-update:

Maybe this is caused by: https://github.com/Mic92/nix-update/pull/433

Nix now actually has an API to get hash mismatches, maybe we can use this instead (the JSON log output can now be written to Unix socket output).
