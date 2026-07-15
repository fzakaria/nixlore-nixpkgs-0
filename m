From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.paho-mqtt: regenerate certificates for tests
Date: Wed, 15 Jul 2026 08:05:22 +0000
Message-ID: <541855.c4978268464@nixpkgs.nixlore.dev>
In-Reply-To: <541855@nixpkgs.nixlore.dev>
References: <541855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541855#issuecomment-4978268464
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More precisely this particular failure
> XFAIL tests/lib/test_03_publish_fill_inflight.py::test_03_publish_fill_inflight

seems unaffected by this PR, and this PR caused a rebuild which caused this failure to materialize on Hydra.  (apparently it's also some impurity)
