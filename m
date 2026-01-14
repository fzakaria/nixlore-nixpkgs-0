From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix typos
Date: Wed, 14 Jan 2026 02:25:04 +0000
Message-ID: <479869.c3747398659@nixpkgs.nixlore.dev>
In-Reply-To: <479869@nixpkgs.nixlore.dev>
References: <479869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479869#issuecomment-3747398659
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eval is failing because I'm touching `pkgs/by-name/README.md`, which only has 3 path components, but the maintainers script at `ci/eval/compare/maintainers.nix:22-27` expects at least 4 components.
