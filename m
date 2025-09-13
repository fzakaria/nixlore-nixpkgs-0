From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: serious-sam-classic-vulkan
Date: Sat, 13 Sep 2025 12:14:08 +0000
Message-ID: <442359.c3288223891@nixpkgs.nixlore.dev>
In-Reply-To: <442359@nixpkgs.nixlore.dev>
References: <442359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442359#issuecomment-3288223891
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the report! I don't know what's going on, but I can't reproduce on my system:

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.43, NixOS, 25.11 (Xantusia), 25.11.20250905.8eb28ad`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.5`
 - channels(root): `"home-manager, nixos, nixos-hardware, nixos-stable-24.05"`
 - nixpkgs: `/nix/store/6wpzhvnb026lab4b2pzph2qlql4zwasa-source`

I tried on current master (204aefe49298b58e5bfc15f1e47ce41402f529b9), nixos-25.05 (8cd5ce828d5d1d16feff37340171a98fc3bf6526) and on the commit built by Hydra (d33e926c80e6521a55da380a4c4c44a7462af405), and `nix build nixpkgs#serious-sam-classic-vulkan` succeeded on all of them. So I suspect this is an intermittent Hydra issue, and it'll be fixed in the next build.

If you haven't already tried locally, could you please do so and close this if it succeeds?
