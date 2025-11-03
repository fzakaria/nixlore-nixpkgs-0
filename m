From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rke2_1_30: remove
Date: Mon, 03 Nov 2025 17:45:44 +0000
Message-ID: <431168.c3481772216@nixpkgs.nixlore.dev>
In-Reply-To: <431168@nixpkgs.nixlore.dev>
References: <431168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431168#issuecomment-3481772216
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.30 reached EOL on (2025-06-28) [suse.com/lifecycle#rke2](https://www.suse.com/lifecycle#rke2)

I see `v1.30.14+rke2r4` to be the latest version in https://update.rke2.io/v1-release/channels

so I think we need to update it to that, and mark it with meta.knownVulnerabilities and backport to 25.05. Then remove it from unstable immediately before cutting 25.11.
