From: "RodEsp" <RodEsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vintagestory: auto-update script
Date: Mon, 10 Nov 2025 14:56:29 +0000
Message-ID: <460371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/460371
X-GitHub-Login: RodEsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @Artturin @GiggleSquid @niraethm @dtomvan, not sure if this is useful but I created a script to auto-update the vintagestory package that you can find [here](https://github.com/RodEsp/dotfiles/blob/main/nixos/vintagestory/update.sh). Since there is no publicly available site that shows the latest version of the Vintage Story client, this finds the latest available version on the CDN and uses that to update the package.

Would you be amenable to a PR to add a version of this script that uses [`update-source-version`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/scripts/update-source-version) instead of the `sed` commands to the vintagestory package?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/460371
