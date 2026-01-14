From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] disktui: 1.2.0 -> 1.3.0
Date: Wed, 14 Jan 2026 20:09:37 +0000
Message-ID: <479475.c3751520096@nixpkgs.nixlore.dev>
In-Reply-To: <479475@nixpkgs.nixlore.dev>
References: <479475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479475#issuecomment-3751520096
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> error: Cannot build '/nix/store/b3hg4zlycfhkjfmrgbn1n8gywx03q6mv-disktui-1.2.0.drv'.

You're building the old version, which indeed doesn't have that file. Make sure you're in the right branch.
