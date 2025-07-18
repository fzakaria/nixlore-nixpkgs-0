From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.7.21 -> 0.7.22
Date: Fri, 18 Jul 2025 09:04:35 +0000
Message-ID: <426276.c3088666780@nixpkgs.nixlore.dev>
In-Reply-To: <426276@nixpkgs.nixlore.dev>
References: <426276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426276#issuecomment-3088666780
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, you could target release-25.05 directly with this PR @Prince213 (and adjust the PR title accordingly)? so we don't have to wait for a separate backport PR when `uv 0.7.22`'s lifespan in nixpkgs master would be shortlived anyway
I've opened a separate PR https://github.com/NixOS/nixpkgs/pull/426319 that targets master to update uv to 0.8.0, as there is little point to doing consecutive uv bumps.
