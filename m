From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update vikunja.nix
Date: Thu, 31 Jul 2025 03:21:51 +0000
Message-ID: <429076.c3138431760@nixpkgs.nixlore.dev>
In-Reply-To: <429076@nixpkgs.nixlore.dev>
References: <429076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429076#issuecomment-3138431760
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, welcome to nixpkgs!

Please format your code (you can run `nix fmt nixos/modules/services/web-apps/vikunja.nix` if flake commands are enabled) to keep the PR checks happy.

Also, update the PR title and commit message to follow the [commit convention](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) — something like `nixos/vikunja: add settings example` might be a good fit.

Personally, I think the phrase "as a Nix attribute set" is a bit redundant in the nixpkgs context.
