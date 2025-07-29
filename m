From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] staging-next-25.05 iteration 2 - 2025-07-29
Date: Tue, 29 Jul 2025 06:02:47 +0000
Message-ID: <429274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429274
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

##### Helpful links

- workflow docs: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#staging
- important jobs:
  https://hydra.nixos.org/job/nixpkgs/staging-next-25.05/unstable#tabs-constituents
  https://hydra.nixos.org/job/nixos/staging-next-25.05-small/tested
- jobsets:
  https://hydra.nixos.org/jobset/nixpkgs/staging-next-25.05
  https://hydra.nixos.org/jobset/nixos/staging-next-25.05-small
- nix-review reports: https://malob.github.io/nix-review-tools-reports/
- previous staging-next-25.05: https://github.com/NixOS/nixpkgs/pull/418358
##### Important breakages

- [ ] `python3*Packages.cfn-lint` on *-darwin: [link to below](#issuecomment-3148004893)
- [ ] `gnat*` on aarch64-linux: [link to below](#issuecomment-3163150519)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/429274
base-commit: 077ce82129b0c13bb71fc46fb5528696bcfd26b4
