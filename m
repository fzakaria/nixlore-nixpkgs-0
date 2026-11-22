From: "dnlzro" <dnlzro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mole-cleaner: 1.58.0 -> 1.74.0
Date: Sun, 22 Nov 2026 14:07:57 +0000
Message-ID: <590211.c7080315385@nixpkgs.nixlore.dev>
In-Reply-To: <590211@nixpkgs.nixlore.dev>
References: <590211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590211#issuecomment-7080315385
X-GitHub-Login: dnlzro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IanHollow That "sandbox = relaxed"  line is just @nixpkgs-review-gha's default on darwin. It's not something I specified in the package. 

I built 46b6269 locally with `sandbox = true` and it passes. The only thing I changed (other than bumping the version) was to skip the new tests that call `/usr/bin/du` and `/usr/bin/plutil` directly, which aren't available in the sandbox.
