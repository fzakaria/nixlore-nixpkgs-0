From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipse: v1.1.0 -> v1.2.0
Date: Sun, 28 Dec 2025 15:47:52 +0000
Message-ID: <474401.r3614735898@nixpkgs.nixlore.dev>
In-Reply-To: <474401@nixpkgs.nixlore.dev>
References: <474401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474401#pullrequestreview-3614735898
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This change looks very messy.

1. Options can be placed in inputs, such as enableWayland, enableX11, and add appropriate asserts. This way it is exposed and overridable. After the change you can add overrides to all-packages.nix to let them build like different packages.
2. The commit message doesn't meet convention in https://github.com/NixOS/nixpkgs/tree/master/pkgs#commit-conventions.
