From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.15.29 -> 1.0.10
Date: Sun, 02 Nov 2025 11:38:05 +0000
Message-ID: <457565.c3477889886@nixpkgs.nixlore.dev>
In-Reply-To: <457565@nixpkgs.nixlore.dev>
References: <457565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457565#issuecomment-3477889886
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cschmatzler I can't reproduce this issue on `aarch64-darwin`. Can you check if this is related to the bun version? I see you still have `bun` v1.3.0. Please update your nixos-unstable branch, which should have `bun` v1.3.1 and check if this issue still persists.
