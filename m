From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/config/users-groups.nix: Fix shellcheck errors when building with systemd.enableStrictShellChecks
Date: Thu, 06 Nov 2025 09:04:28 +0000
Message-ID: <453407.c3496004637@nixpkgs.nixlore.dev>
In-Reply-To: <453407@nixpkgs.nixlore.dev>
References: <453407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453407#issuecomment-3496004637
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The intention here largely aligns with https://github.com/NixOS/nixpkgs/pull/363209. It is not a straight duplicate, but considering the other PR has a couple other oversights it is trying to mitigate (and is older) i am tempted to prefer that one over this one.
