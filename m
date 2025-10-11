From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tt-burnin: init at 0.2.4
Date: Sat, 11 Oct 2025 16:31:07 +0000
Message-ID: <444750.rc2423029121@nixpkgs.nixlore.dev>
In-Reply-To: <444750@nixpkgs.nixlore.dev>
References: <444750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444750#discussion_r2423029121
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tt-burnin/default.nix b/pkgs/development/python-modules/tt-burnin/default.nix

```suggestion

  # No tests
  doCheck = false;

```
Sorry, missed that in the previous review.

It seems that the package has no tests (right?). If so, explicitly disable the check phase.
