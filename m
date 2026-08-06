From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] various pkgs: drop setuptools dependency, pin setuptools_80; jenkins-job-builder: 6.4.4 -> 6.5.0
Date: Thu, 06 Aug 2026 14:35:43 +0000
Message-ID: <549608.rc3729721059@nixpkgs.nixlore.dev>
In-Reply-To: <549608.patch.c32b01ce6dac@nixpkgs.nixlore.dev>
References: <549608@nixpkgs.nixlore.dev> <549608.patch.c32b01ce6dac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549608#discussion_r3729721059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pbr/default.nix b/pkgs/development/python-modules/pbr/default.nix

I think that is only a fallback and it is not really required see https://github.com/search?q=repo%3Aopenstack%2Fpbr+pkg_resources&type=commits&s=committer-date&o=desc and https://github.com/openstack/pbr/blob/e15d7835dc6917090e937b179647fcac84be277a/pbr/_compat/metadata.py#L59
