From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Sat, 28 Mar 2026 22:23:34 +0000
Message-ID: <493089.rc3005402003@nixpkgs.nixlore.dev>
In-Reply-To: <493089.rc3000651186@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.rc3000651186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r3005402003
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modal/default.nix b/pkgs/development/python-modules/modal/default.nix

Sorry, I meant `nativeBuildInputs` indeed.
There is no real practical difference between `nativeBuildInputs` and `build-system`, but `build-system` is intended to be exclusively for the python build dependencies, not extra tooling.
