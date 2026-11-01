From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: inherit maintainers from immich package
Date: Sun, 01 Nov 2026 21:08:55 +0000
Message-ID: <581862.r5730275173@nixpkgs.nixlore.dev>
In-Reply-To: <581862@nixpkgs.nixlore.dev>
References: <581862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581862#pullrequestreview-5730275173
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not `inherit (pkgs.immich.meta) maintainers`?
