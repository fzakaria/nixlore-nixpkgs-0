From: "oxcl" <oxcl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handy: init at 0.8.3
Date: Mon, 11 May 2026 06:38:48 +0000
Message-ID: <507754.c4418134950@nixpkgs.nixlore.dev>
In-Reply-To: <507754@nixpkgs.nixlore.dev>
References: <507754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507754#issuecomment-4418134950
X-GitHub-Login: oxcl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i wasn't able to install handy with this PR:
```nix
error: Cannot build '/nix/store/hr1d0hfr8yza5f2fvpw481qjszr58grz-handy-0.8.3.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/119zczacir93xnxav3x73dfrgb41as5y-handy-0.8.3
       Last 8 log lines:
       > structuredAttrs is enabled
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/wqhcqngann5vqk7lmq2p4r81ccp7b2vy-source
       > source root is source
       > Executing cargoSetupPostUnpackHook
       > Finished cargoSetupPostUnpackHook
       > Running phase: patchPhase
       > substituteInPlace called without any files to operate on (files must come before options!)
       For full logs, run:
         nix log /nix/store/hr1d0hfr8yza5f2fvpw481qjszr58grz-handy-0.8.3.drv
error: Cannot build '/nix/store/08r512kgh9adf772ly5083vyp8xcxy6h-home-manager-path.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/933x6wza4208aqqqww12ykn2sc514irh-home-manager-path
error: Build failed due to failed dependency
error: Cannot build '/nix/store/6d1b0il97s4991akzv8qkyjggazaa2kz-hm_fontconfigconf.d10hmfonts.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/36pmldrj8lnfh6ksp9y25l55vwcgyg94-hm_fontconfigconf.d10hmfonts.conf
error: Cannot build '/nix/store/n5zzqxzbdh18sd2i9vihwk5cfxcsyvjz-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/vw9h41gidqff15mq125db836vzbvrlg2-home-manager-generation
error: Cannot build '/nix/store/0wh2gy1d90zqyl8hijhp0kj089fmm800-user-environment.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/a1ap48517i8syy7l5b3siq76qx6bh5h2-user-environment
error: Build failed due to failed dependency
error: Build failed due to failed dependency
error: Cannot build '/nix/store/ynlq7abx9fjm4d464nkmsx8dq64ckn82-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/cl7pk0s05gkjlv8yyjgq0h4a5isk6va9-etc
error: Cannot build '/nix/store/b5dsvf9k8sdik3p05qpcbyns6j4b1h38-unit-home-manager-user.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/jpz5qlxl4b1mphcha71l5a88rpqdd1pb-unit-home-manager-user.service
error: Build failed due to failed dependency
error: Cannot build '/nix/store/6v8b57hb8bnmr2n79952la652gk1cnxd-activate.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/8ns97hhr2idyg42fsna9wyf86d2h9yp4-activate
error: Cannot build '/nix/store/87bdwpig52q61gzqh1z9wv870gb2bl6n-nixos-system-machine-26.05.20260430.15f4ee4.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/185gr87i4xlgc6yzrvx1d93ybf2svi5m-nixos-system-machine-26.05.20260430.15f4ee4
error: Build failed due to failed dependency
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '.#nixosConfigurations."machine".config.system.build.toplevel' --no-link --impure' returned non-zero exit status 1.
```
