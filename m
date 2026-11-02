From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] herdr-core, herdr-desktop: init
Date: Mon, 02 Nov 2026 02:16:58 +0000
Message-ID: <581031.r5731452046@nixpkgs.nixlore.dev>
In-Reply-To: <581031@nixpkgs.nixlore.dev>
References: <581031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581031#pullrequestreview-5731452046
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Works end-to-end on aarch64-darwin, including machine add in herdr-app. @iamppborah IMO keeping `zigDeps` is better. The sandbox is off by default on Darwin, and `herdr` already uses `zig_0_16.fetchDeps` the same way. If we go with tophcodes/nixpkgs#2 instead, regenerating `ghostty-deps.nix` needs to be wired into the updateScript manually.

Reviewed-by: recutita <recutita@users.noreply.github.com>
