From: "an1nf" <an1nf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deluge: use standard-pkg-resources
Date: Thu, 30 Jul 2026 03:27:10 +0000
Message-ID: <546761.c5126043540@nixpkgs.nixlore.dev>
In-Reply-To: <546761@nixpkgs.nixlore.dev>
References: <546761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546761#issuecomment-5126043540
X-GitHub-Login: an1nf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`standard-pkg-resources` (https://pypi.org/project/standard-pkg-resources/) is an independent `pkg_resources` redistribution maintained by the Python Packaging Authority itself. Added it as its own package and use it alongside the regular, unmodified `setuptools`: no pin, no override, no duplicate-package conflict.
