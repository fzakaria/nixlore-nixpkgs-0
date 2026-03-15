From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages: Migrate to rocm-systems/rocm-libraries monorepos
Date: Sun, 15 Mar 2026 14:35:53 +0000
Message-ID: <500021.c4063115129@nixpkgs.nixlore.dev>
In-Reply-To: <500021@nixpkgs.nixlore.dev>
References: <500021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500021#issuecomment-4063115129
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bit worried about the size of the single large src clone now or in the future exceeding the hydra output limit with this approach. AMD have a habit of checking in large files.

We have an example in tree of using sparseCheckout with `rocm-systems` like so, could just use this pattern widely:

https://github.com/NixOS/nixpkgs/blob/d973d0d625a211122a39455d99cd0b12fea8096b/pkgs/development/rocm-modules/rocprof-trace-decoder/default.nix#L16-L26
