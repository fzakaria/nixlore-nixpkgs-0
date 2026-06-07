From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pipx: 1.8.0 -> 1.14.0, fix, clean
Date: Sun, 07 Jun 2026 21:11:32 +0000
Message-ID: <526458.rc3370092665@nixpkgs.nixlore.dev>
In-Reply-To: <526458.patch.fe1a020dcce9@nixpkgs.nixlore.dev>
References: <526458@nixpkgs.nixlore.dev> <526458.patch.fe1a020dcce9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526458#discussion_r3370092665
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pipx/default.nix b/pkgs/development/python-modules/pipx/default.nix

* i believe these typically go in nativeCheckInputs.
* does pytest-cov-stub work?
* pytest should aready be propagated by pytestCheckHook
