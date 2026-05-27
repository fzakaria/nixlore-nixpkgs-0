From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] colmap: cleanup, fix on aarch64-linux and darwin
Date: Wed, 27 May 2026 11:23:21 +0000
Message-ID: <524173.c4554068471@nixpkgs.nixlore.dev>
In-Reply-To: <524173@nixpkgs.nixlore.dev>
References: <524173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524173#issuecomment-4554068471
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you trying the exact same binary on Cortex as Ampere?
> […](#)
> On Wed, 27 May 2026, 10.49 Gaétan Lepage, ***@***.***> wrote: *GaetanLepage* left a comment ([NixOS/nixpkgs#524173](https://github.com/NixOS/nixpkgs/pull/524173)) <[#524173 (comment)](https://github.com/NixOS/nixpkgs/pull/524173#issuecomment-4552962606)> Very strange, I can't reproduce it on cortex... Indeed: On cortex, the test passes. On Ampere, it crashes. If you take out the exclusion for the meshing test does it build on hydra? Looks like it also crashes on Hydra: https://hydra.nixos.org/build/330599820/nixlog/1 — Reply to this email directly, view it on GitHub <#524173?email_source=notifications&email_token=AAGLJTZKV6V3C3BEL66FYZD442TZ3A5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTINJVGI4TMMRWGA3KM4TFMFZW63VQOJSXM2LFO5PXEZLROVSXG5DFMSSWK5TFNZ2KYZTPN52GK4S7MNWGSY3L#issuecomment-4552962606>, or unsubscribe <https://github.com/notifications/unsubscribe-auth/AAGLJTZBJOQZI2YRBC7NYX3442TZ3AVCNFSM6AAAAACZMVTKCOVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHM2DKNJSHE3DENRQGY> . Triage notifications, keep track of coding agent tasks and review pull requests on the go with GitHub Mobile for iOS <https://github.com/notifications/mobile/ios/AAGLJT4LS2MAZWT55MPBZEL442TZ3A5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTINJVGI4TMMRWGA3KM4TFMFZW63VQOJSXM2LFO5PXEZLROVSXG5DFMSSWK5TFNZ2KUZTPN52GK4S7NFXXG> and Android <https://github.com/notifications/mobile/android/AAGLJT4MXXRYIS2Z5YFTHIT442TZ3A5CNFSNUABFM5UWIORPF5TWS5BNNB2WEL2JONZXKZKDN5WW2ZLOOQXTINJVGI4TMMRWGA3KM4TFMFZW63VQOJSXM2LFO5PXEZLROVSXG5DFMSSWK5TFNZ2K4ZTPN52GK4S7MFXGI4TPNFSA>. Download it today! You are receiving this because your review was requested.Message ID: ***@***.***>

I'm trying to build the exact same nix derivation, which first builds the package and then runs the gtest suite. I don't know if the produced binaries are bit-to-bit equivalent.
