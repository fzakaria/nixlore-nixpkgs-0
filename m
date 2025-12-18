From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.torchao, python3Packages.torchtune: disable tests that fail on darwin, adopt
Date: Thu, 18 Dec 2025 20:28:49 +0000
Message-ID: <471546.c3672104847@nixpkgs.nixlore.dev>
In-Reply-To: <471546@nixpkgs.nixlore.dev>
References: <471546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471546#issuecomment-3672104847
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage update: found and disabled tests that were failing on x86_64-darwin. Applying aarch64 exclusions to x86_64 as well (it's a major overlap). Added myself as another maintainer. Confirmed everything builds. && If we can get this merged, I can look at executorch next (this is a prerequisite).
