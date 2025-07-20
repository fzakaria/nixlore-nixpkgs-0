From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opencode: 0.2.33 -> 0.3.22
Date: Sun, 20 Jul 2025 06:49:30 +0000
Message-ID: <426047.c3093653992@nixpkgs.nixlore.dev>
In-Reply-To: <426047@nixpkgs.nixlore.dev>
References: <426047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426047#issuecomment-3093653992
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I found the use of `.updateScript` a bit underdocumented. May I ask your exact incantation and whether that also updated `node_modules` hashes for all systems @delafthi ?

`updateScript` runs `nix-update --subpackage tui --subpackage node_modules`. However, you're right that the `node_modules` output hashes need to be manually calculated, as `nix-update` does not automatically update them (see https://github.com/Mic92/nix-update?tab=readme-ov-file#features).
