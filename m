From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvtop: 3.3.1 -> 3.3.2
Date: Tue, 10 Feb 2026 21:23:35 +0000
Message-ID: <488977.c3880787695@nixpkgs.nixlore.dev>
In-Reply-To: <488977@nixpkgs.nixlore.dev>
References: <488977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488977#issuecomment-3880787695
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To avoid multiple update PRs (one per GPU variant), we can add a `nix-update-script` that pins `attrPath = "nvtopPackages.full"`. That limits nix-update to a single attribute while still updating `build-nvtop.nix`, which is shared by all variants.

Excellent if works!
