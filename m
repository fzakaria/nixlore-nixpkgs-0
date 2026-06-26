From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] perlPackages: bulk security updates
Date: Fri, 26 Jun 2026 20:51:12 +0000
Message-ID: <533010.c4813341631@nixpkgs.nixlore.dev>
In-Reply-To: <533010@nixpkgs.nixlore.dev>
References: <533010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533010#issuecomment-4813341631
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-26.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-26.05
git worktree add -d .worktree/backport-533010-to-staging-26.05 origin/staging-26.05
cd .worktree/backport-533010-to-staging-26.05
git switch --create backport-533010-to-staging-26.05
git cherry-pick -x 66e7adfa8f255bff2e1ec8c12b888a8514aad48c 7a4c9efd01e0980532edff7245f49768ad1deb01 9020587aa04036671788a5745f2ea63df581b064 0002e3ea35b952f747cc1cd19657f729422b7f42 f1ec9089c3939acbba18a7e3c1650eff87cdf9c4 32536524aff1b490a54ec6d4e60c89f6f2252423 f57d979624839d4840d60f6c134a24b83dd95ecb 5ebb6bf806f336e1a44479bcfc65ae10c7284a79 47c2f1daf9350d321fe5a41ef4fa550f3f8a7d85 46324ed6bb63470975f19e9e4ba58e9ceadf268c de1d803f4387e8afbccf6a7650b8a8ff0c45b2fc 9f61f7a1b02416d738b87a5c97d586d8fe3dd250 b7bd8c9e93c0cab35230863db815c3cafaa9bd41 f098e09528a436b2119e1bdee879d12079b8567f e86a4b4e44855be1d7c7ba081f2d057c98ebb928 261df4c82cbef82eff433195316c3222c9dd5873 5fb740257c36a83351b79b1dc15d8056a1533976 62e6ec8536bbdb987df446af821549d619a10aca 4b37127ec079734d0201385a0f3f96e1c6c20f45 d22c1175af2ad1614c19f547a34677bc9250618d 55c68fd7a07225921f12f09c3fca242c5335dd53 02ee43b56f68a424ce31e1c986b9fe4dccb1cb2f 3cb2e3221aacd925b9a2ff29b2f7ba60a0517bad 02bfa3d8bc458884286314b9b12121c5578e34f1 2c79c8f23a6b7a61195c7f53622ef68ed3a84e9f 49ef24302dabf5edc456c4ed56af2133cac0b48c 5b6275f4054ef7e0c374079db3bfd761b710aad4 a06c0268f6fadd8d6a070df7f3bf30cec3ee0237 d95a5e6344e6e7b308e6c6e35cadfd37da5229a9 03a06252a45713863ded5d69ef44e0a738281389
```
