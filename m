From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.comet-ml: 3.55.0 -> 3.58.1
Date: Tue, 16 Jun 2026 12:32:35 +0000
Message-ID: <532236.rc3420699019@nixpkgs.nixlore.dev>
In-Reply-To: <532236.rc3419546806@nixpkgs.nixlore.dev>
References: <532236@nixpkgs.nixlore.dev> <532236.rc3419546806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532236#discussion_r3420699019
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/comet-ml/default.nix b/pkgs/development/python-modules/comet-ml/default.nix

Most of the time, unit-tests are fully compatible with `pytestCheckHook`. If the number of test dependencies is not atrocious, we should do our best to enable them.
