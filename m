From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nrfutil: fix aarch64-linux; add darwin support; convenience 'withAllExtensions' passthru
Date: Thu, 23 Jul 2026 11:01:19 +0000
Message-ID: <493341.c5057634063@nixpkgs.nixlore.dev>
In-Reply-To: <493341@nixpkgs.nixlore.dev>
References: <493341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493341#issuecomment-5057634063
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Presently troubleshooting an issue #519241 on x86_64-linux that the nrfutil-ble-sniffer extension doesn't install its Wireshark extcap plugins in a way Wireshark can use, and the bootstrap command also fails to run.
> 
> I see you've updated `update.sh`, but are keeping the package release versions in `source.nix`. (nrfutil 8.1.1 from 2025-08 & nrfutil-ble-sniffer 0.16.2 form 2025-04 when 8.2.0 & 0.19.0 were released last month, and there were other updates predating this PR being opened Are there issues with the new versions?

@Merikei thanks for flagging this.

I respun to update to the latest commits, so that's fixed now.

Unfortunately this doesn't resolve #519241 - the bootstrap command still looks for files under `~/.nrfutil`, but that's out of scope for this PR.
