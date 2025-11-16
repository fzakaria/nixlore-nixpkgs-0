From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipses.plugins: Remove bytecode-outline
Date: Sun, 16 Nov 2025 14:00:36 +0000
Message-ID: <462213.c3538784224@nixpkgs.nixlore.dev>
In-Reply-To: <462213@nixpkgs.nixlore.dev>
References: <462213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462213#issuecomment-3538784224
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/461935#issuecomment-3538782348 to resolve the CI failure. Will need a rebase on master once that PR is merged, then you can move the `throw` to the other conditional throws at the bottom: https://github.com/NixOS/nixpkgs/compare/5f85b5d10313ca4c36c9b13127e857b63070dee9..2855c38f55be6857ad3f0932e8e77ffa997083e6
