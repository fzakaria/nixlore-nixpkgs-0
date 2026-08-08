From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport staging-26.05] various pkgs: drop setuptools dependency, pin setuptools_80; jenkins-job-builder: 6.4.4 -> 6.5.0
Date: Sat, 08 Aug 2026 19:19:28 +0000
Message-ID: <550563.c5227706797@nixpkgs.nixlore.dev>
In-Reply-To: <550563@nixpkgs.nixlore.dev>
References: <550563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550563#issuecomment-5227706797
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: evaluation aborted with the following error message: 'lib.customisation.callPackageWith: Function called without required argument "setuptools_80" at /nix/store/2x67pfam82r0fay54364k7phvs2wkdmv-source/pkgs/development/python-modules/jenkins-job-builder/default.nix:13'

setuptools_80 is only a thing in the master branch, not release-26.05.
