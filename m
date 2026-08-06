From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] various pkgs: drop setuptools dependency, pin setuptools_80; jenkins-job-builder: 6.4.4 -> 6.5.0
Date: Thu, 06 Aug 2026 14:37:43 +0000
Message-ID: <549608.rc3729738285@nixpkgs.nixlore.dev>
In-Reply-To: <549608.patch.a8c66f9011e8@nixpkgs.nixlore.dev>
References: <549608@nixpkgs.nixlore.dev> <549608.patch.a8c66f9011e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549608#discussion_r3729738285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-jenkins/default.nix b/pkgs/development/python-modules/python-jenkins/default.nix

Should not be required since https://opendev.org/jjb/python-jenkins/commit/876a2a928cf97f105e805ea2901e697e27eb833b
