From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.seaborn: disable flaky test on Darwin
Date: Sun, 12 Jul 2026 17:56:15 +0000
Message-ID: <541124.rc3566814916@nixpkgs.nixlore.dev>
In-Reply-To: <541124.rc3566812883@nixpkgs.nixlore.dev>
References: <541124@nixpkgs.nixlore.dev> <541124.rc3566812883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541124#discussion_r3566814916
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/seaborn/default.nix b/pkgs/development/python-modules/seaborn/default.nix

Since you modernize it by using finalAttrs and enabled structuredAttrs anyway, it would be nice to ride this along as well.
