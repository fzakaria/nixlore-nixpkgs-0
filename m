From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] awscli: 1.44.21 -> 1.45.56
Date: Sat, 05 Sep 2026 19:39:40 +0000
Message-ID: <547241.rc3941837211@nixpkgs.nixlore.dev>
In-Reply-To: <547241.patch.b68bf5940e6b@nixpkgs.nixlore.dev>
References: <547241@nixpkgs.nixlore.dev> <547241.patch.b68bf5940e6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547241#discussion_r3941837211
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiobotocore/default.nix b/pkgs/development/python-modules/aiobotocore/default.nix

Could you update the build and test inputs alongside the version bump? 3.9.0 uses `hatchling` and `hatch-fancy-pypi-readme`, but build-system still contains `setuptools`.
