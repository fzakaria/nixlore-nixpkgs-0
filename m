From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nrfutil: fix aarch64-linux; add darwin support; convenience 'withAllExtensions' passthru
Date: Wed, 27 May 2026 10:58:37 +0000
Message-ID: <493341.c4553901583@nixpkgs.nixlore.dev>
In-Reply-To: <493341@nixpkgs.nixlore.dev>
References: <493341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493341#issuecomment-4553901583
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presently troubleshooting an issue https://github.com/NixOS/nixpkgs/issues/519241 on x86_64-linux that the nrfutil-ble-sniffer extension doesn't install its Wireshark extcap plugins in a way Wireshark can use, and the bootstrap command also fails to run.

I see you've updated `update.sh`, but are keeping the package release versions in `source.nix`. (nrfutil 8.1.1 from 2025-08 & nrfutil-ble-sniffer 0.16.2 form 2025-04  when 8.2.0 & 0.19.0 were released last month, and there were other updates predating this PR being opened
Are there issues with the new versions?
