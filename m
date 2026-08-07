From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commafeed: 7.1.0 -> 7.2.1
Date: Fri, 07 Aug 2026 14:25:33 +0000
Message-ID: <550066.c5218283851@nixpkgs.nixlore.dev>
In-Reply-To: <550066@nixpkgs.nixlore.dev>
References: <550066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550066#issuecomment-5218283851
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got a hashmissmatch:

```
error: hash mismatch in fixed-output derivation '/nix/store/svac99msw6maz6apfpfn068fdzydpknv-maven-deps-commafeed-7.2.1.drv':
           likely URL: (unknown)
            specified: sha256-zOovuFi7v1cxNQJ9bVsS3M04kuMHUgF7EDSvdyZT1qY=
                  got: sha256-2s95x2wVe+dsxpohu2OaK7y+o3Om9C/IBuLFEGM3TfQ=
        expected path: /nix/store/vk4gmgp1xwd8v55916xrbql2j2qg85bf-maven-deps-commafeed-7.2.1
             got path: /nix/store/1sw40lkgxjyybz1hnq7cbxziq0mgaa15-maven-deps-commafeed-7.2.1
error: 1 dependencies of derivation '/nix/store/bs2srd6csl1ddhyfg15n881mb5yfkk1g-commafeed-7.2.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6m8qx2hh4hhlcs10bd39a4mkmj8sdx4v-review-shell.drv' failed to build
```
