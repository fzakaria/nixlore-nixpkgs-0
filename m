From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/tests/{k3s,rke2}: merge & cleanup
Date: Thu, 11 Dec 2025 16:39:06 +0000
Message-ID: <469788.rc2611298547@nixpkgs.nixlore.dev>
In-Reply-To: <469788.r3567350450@nixpkgs.nixlore.dev>
References: <469788@nixpkgs.nixlore.dev> <469788.r3567350450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469788#discussion_r2611298547
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/default.nix b/ci/default.nix

Oh I wasn't aware of this, this is something that should have been removed in https://github.com/NixOS/nixpkgs/pull/465406. Should be moved to a separate commit as it's not related to the test merge
