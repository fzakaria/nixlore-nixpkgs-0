From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] various pkgs: drop setuptools dependency, pin setuptools_80; jenkins-job-builder: 6.4.4 -> 6.5.0
Date: Fri, 07 Aug 2026 07:11:05 +0000
Message-ID: <549608.rc3734064662@nixpkgs.nixlore.dev>
In-Reply-To: <549608.rc3729738285@nixpkgs.nixlore.dev>
References: <549608@nixpkgs.nixlore.dev> <549608.rc3729738285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549608#discussion_r3734064662
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-jenkins/default.nix b/pkgs/development/python-modules/python-jenkins/default.nix

Removed setuptools. Built the package using `nix-build -A python3Packages.python-jenkins` and ran Jenkins tests using `nix-build -A jenkins.tests`. Everything still builds and works.
