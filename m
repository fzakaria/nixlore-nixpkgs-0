From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] cq-editor: init at 0.7.0
Date: Mon, 02 Feb 2026 16:16:09 +0000
Message-ID: <486070.c3836198490@nixpkgs.nixlore.dev>
In-Reply-To: <486070@nixpkgs.nixlore.dev>
References: <486070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486070#issuecomment-3836198490
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cjshearer with https://github.com/NixOS/nixpkgs/pull/442540, we can create a python venv with some system python packages from nixpkgs while others from pypi.

The key to use cq-editor is to  package the hard c dep cadquery-ocp in nixpkgs, while we can install other pure python/javascript  pacakges from pypi. Maintaing trame* packages can be painfull jobs as these projects are managed/published by npm's semantic-release which is unfriendly to linux distro maintainers. But i am not against that you take the responsibility to package all these depdenencies cq-editor need in nixpkgs.
