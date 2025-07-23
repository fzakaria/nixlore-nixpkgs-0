From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imageio: fix build, enable most tests
Date: Wed, 23 Jul 2025 18:02:07 +0000
Message-ID: <427800.rc2226288601@nixpkgs.nixlore.dev>
In-Reply-To: <427800@nixpkgs.nixlore.dev>
References: <427800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427800#discussion_r2226288601
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/imageio/0002-tests-mark-more-tests-as-needing-the-internet.patch b/pkgs/development/python-modules/imageio/0002-tests-mark-more-tests-as-needing-the-internet.patch

Does it make sense to create a upstream PR for that patch and just fetch the patch then from github instead of using custom patches for fixing upstream things? 

I assume other downstream users (so other distro maintainers) might find that also useful if they use sandboxed build systems.
