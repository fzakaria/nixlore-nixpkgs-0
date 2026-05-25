From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: fails to launch
Date: Mon, 25 May 2026 12:14:26 +0000
Message-ID: <523427.c4534167628@nixpkgs.nixlore.dev>
In-Reply-To: <523427@nixpkgs.nixlore.dev>
References: <523427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523427#issuecomment-4534167628
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sincerely that module shouldn't be adding that suid-wrapper to bwrap at all, the only one we actually need is https://github.com/NixOS/nixpkgs/blob/29916453413845e54a65b8a1cf996842300cd299/nixos/modules/programs/gamescope.nix#L69 -- There are probably better ways to avoid a crash there.
