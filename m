From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] various pkgs: drop setuptools dependency, pin setuptools_80; jenkins-job-builder: 6.4.4 -> 6.5.0
Date: Thu, 06 Aug 2026 14:38:40 +0000
Message-ID: <549608.rc3729746077@nixpkgs.nixlore.dev>
In-Reply-To: <549608.patch.95fc5507b78d@nixpkgs.nixlore.dev>
References: <549608@nixpkgs.nixlore.dev> <549608.patch.95fc5507b78d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549608#discussion_r3729746077
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testscenarios/default.nix b/pkgs/development/python-modules/testscenarios/default.nix

Since https://github.com/testing-cabal/testscenarios/commit/f4e1ace4f382159c4ecff0b6706d95173f434103 I don't think the repo is even using setuptools
