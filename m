From: "71rd" <71rd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: switch location of rules to be removed to `/run`
Date: Tue, 11 Aug 2026 10:50:08 +0000
Message-ID: <551381.c5252167041@nixpkgs.nixlore.dev>
In-Reply-To: <551381@nixpkgs.nixlore.dev>
References: <551381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551381#issuecomment-5252167041
X-GitHub-Login: 71rd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old file in /var/lib should be automatically deleted when nftables is stopped.
So 'nixos-rebuild switch'  restarting nftables or a clean shutdown should both remove the file
