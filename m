From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.azure-mgmt-containerinstance: migrate to pyproject
Date: Fri, 05 Jun 2026 08:20:26 +0000
Message-ID: <528250.rc3361380097@nixpkgs.nixlore.dev>
In-Reply-To: <528250.rc3361308132@nixpkgs.nixlore.dev>
References: <528250@nixpkgs.nixlore.dev> <528250.rc3361308132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528250#discussion_r3361380097
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-containerinstance/default.nix b/pkgs/development/python-modules/azure-mgmt-containerinstance/default.nix

yes, but the deps are a little different from the current `main` tip and at version `10.1.0`, so i will use the one from `10.1.10` then :D (`typing-extension` is only gated for python version < `3.8.0` so its unnecessary here)
