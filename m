From: "Letgamer" <Letgamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.angr: unbreak and fix dependencies
Date: Mon, 12 Oct 2026 14:06:30 +0000
Message-ID: <573135.rc4248926638@nixpkgs.nixlore.dev>
In-Reply-To: <573135.rc4248154286@nixpkgs.nixlore.dev>
References: <573135@nixpkgs.nixlore.dev> <573135.rc4248154286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573135#discussion_r4248926638
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ailment/default.nix b/pkgs/development/python-modules/ailment/default.nix

The simple reason for it is that the package has been moved into angr directly and the repo is archived: https://github.com/angr/ailment
