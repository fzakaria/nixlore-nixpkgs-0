From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trio-websocket: disable test due to race condition (Darwin)
Date: Tue, 21 Apr 2026 06:30:59 +0000
Message-ID: <511502.c4286382155@nixpkgs.nixlore.dev>
In-Reply-To: <511502@nixpkgs.nixlore.dev>
References: <511502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511502#issuecomment-4286382155
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently (some retry) we have all the binaries in the current `staging-next`:
https://hydra.nixos.org/eval/1824616?filter=trio-websocket

So let me defer these nontrivial rebuilds to the next iteration.
