From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: fix regression, propagating too much
Date: Tue, 04 Nov 2025 16:00:14 +0000
Message-ID: <457424.c3486751990@nixpkgs.nixlore.dev>
In-Reply-To: <457424@nixpkgs.nixlore.dev>
References: <457424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457424#issuecomment-3486751990
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks building `ucx`. [Error log](https://hydra.nix-community.org/build/12119/nixlog/4).
