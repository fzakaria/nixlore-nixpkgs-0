From: "codifryed" <codifryed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: 2.1.0 -> 3.0.1
Date: Sat, 25 Oct 2025 10:36:03 +0000
Message-ID: <455317.rc2462711631@nixpkgs.nixlore.dev>
In-Reply-To: <455317.patch.716e2f892a25@nixpkgs.nixlore.dev>
References: <455317@nixpkgs.nixlore.dev> <455317.patch.716e2f892a25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455317#discussion_r2462711631
X-GitHub-Login: codifryed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/coolercontrol/default.nix b/pkgs/applications/system/coolercontrol/default.nix

I think we could also add the `aarch64-linux` platform now, which gained support with v2.2.2
(tested working across various distros and builds with this arch)
