From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pdfding: 1.9.0 -> 1.10.0
Date: Fri, 10 Jul 2026 03:36:04 +0000
Message-ID: <540184.c4931738091@nixpkgs.nixlore.dev>
In-Reply-To: <540184@nixpkgs.nixlore.dev>
References: <540184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540184#issuecomment-4931738091
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures on aarch64-linux are due to gha runners lacking kvm and being not powerful enough.

https://github.com/NixOS/nixpkgs/blob/1f67b2542cd28cacf647a01bad01c3ea762f5c62/nixos/lib/test-driver/src/test_driver/machine/__init__.py#L1067-L1075

Timed out here. [logs](https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/29065906081/job/86277236428#step:6:5591)

I'll try posting single nixosTest for the aarch64-linux runner. https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/29067163204
