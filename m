From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blesh: build from source
Date: Fri, 12 Jun 2026 03:36:03 +0000
Message-ID: <530376.c4687107050@nixpkgs.nixlore.dev>
In-Reply-To: <530376@nixpkgs.nixlore.dev>
References: <530376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530376#issuecomment-4687107050
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer Added a new patch to address [a WSL report on the previous PR](https://github.com/NixOS/nixpkgs/pull/521218#issuecomment-4686597025). ble.sh's [`initialize-runtime-directory/.base`](https://github.com/akinomyoga/ble.sh/blob/f38850cb0add16f110341a517ff7c849adb43e57/ble.pp#L1934-L1941) tries to create the runtime directory under the installation base, which is read-only as long as it's installed via Nix, so the patch disables it. Could you take another look?
