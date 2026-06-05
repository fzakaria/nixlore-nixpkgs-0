From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.anyqt: migrate to pyproject
Date: Fri, 05 Jun 2026 02:41:49 +0000
Message-ID: <527956.rc3360023156@nixpkgs.nixlore.dev>
In-Reply-To: <527956.rc3359310314@nixpkgs.nixlore.dev>
References: <527956@nixpkgs.nixlore.dev> <527956.rc3359310314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527956#discussion_r3360023156
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anyqt/default.nix b/pkgs/development/python-modules/anyqt/default.nix

I actually found a better way to make this work, just need some setup in `preCheck`.
