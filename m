From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.17.0 -> 18.19.0
Date: Mon, 17 Aug 2026 01:58:58 +0000
Message-ID: <552912.c5310932444@nixpkgs.nixlore.dev>
In-Reply-To: <552912@nixpkgs.nixlore.dev>
References: <552912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552912#issuecomment-5310932444
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build fails on aarch64-darwin because upstream's beforePack hook invokes `/usr/bin/iconutil`, which is unavailable in the Nix build sandbox.
I will create a separate PR to fix this issue.
