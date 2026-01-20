From: "H2WO4" <H2WO4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tuxedo-drivers: incompatibility with unstable?
Date: Tue, 20 Jan 2026 14:07:45 +0000
Message-ID: <480391.c3773063162@nixpkgs.nixlore.dev>
In-Reply-To: <480391@nixpkgs.nixlore.dev>
References: <480391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480391#issuecomment-3773063162
X-GitHub-Login: H2WO4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sh4k095 Don't worry, it's just that while the PR did get merged, `nixpkgs` only actually updates every few days.

So, unless you specifically pin the latest commit in your `flake.nix`, it won't be updated until a new "version" is packaged.

It should work in around 1-2 days max.
