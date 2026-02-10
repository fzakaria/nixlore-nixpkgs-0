From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyiceberg: 0.10.0 -> 0.11.0
Date: Tue, 10 Feb 2026 23:29:14 +0000
Message-ID: <489002.rc2790766834@nixpkgs.nixlore.dev>
In-Reply-To: <489002.patch.c4ce4e2a1b60@nixpkgs.nixlore.dev>
References: <489002@nixpkgs.nixlore.dev> <489002.patch.c4ce4e2a1b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489002#discussion_r2790766834
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyiceberg/default.nix b/pkgs/development/python-modules/pyiceberg/default.nix

zstandard no longer optional, and new optional dep `entra-auth = ["azure-identity>=1.25.1"]`
