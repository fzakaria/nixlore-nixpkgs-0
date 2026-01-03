From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.f3d: fix src hash
Date: Sat, 03 Jan 2026 09:37:36 +0000
Message-ID: <475387.c3706927936@nixpkgs.nixlore.dev>
In-Reply-To: <475387@nixpkgs.nixlore.dev>
References: <475387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475387#issuecomment-3706927936
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch!

It seems the github tarballs don't resolve the lfs pointer files anymore? Alternative fix: https://github.com/NixOS/nixpkgs/pull/476540
