From: "nix-julia" <nix-julia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xray: 26.9.9 -> 26.10.31
Date: Fri, 06 Nov 2026 05:32:57 +0000
Message-ID: <576986.c6677784813@nixpkgs.nixlore.dev>
In-Reply-To: <576986@nixpkgs.nixlore.dev>
References: <576986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576986#issuecomment-6677784813
X-GitHub-Login: nix-julia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The combined size of geoip-full.dat and geosite-expand.dat is about 171 MB. Xray-rules-dat publishes a new release every day: https://github.com/XTLS/Xray-rules-dat/releases
We could work around the update churn by updating the files manually once a month, but that wouldn’t solve the issue that releases are only kept for seven days.
With Xray’s geodata config, users can also customize the files and choose how often they’re updated: https://github.com/XTLS/Xray-docs-next/blob/main/docs/en/config/geodata.md
