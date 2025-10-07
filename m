From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: establish builtins prefix convention for prelude
Date: Tue, 07 Oct 2025 11:41:14 +0000
Message-ID: <449123.c3376510056@nixpkgs.nixlore.dev>
In-Reply-To: <449123@nixpkgs.nixlore.dev>
References: <449123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449123#issuecomment-3376510056
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> all builtins that are available globally in both Nix and Lix since 2.18

I commented this on the nixf PR as well, but for coherence I'll mention it here:

Every globally-exposed primop (not prefixed with `__`) has been present since nix 2.3, except for
* `break` (added 3 years ago in https://github.com/NixOS/nix/pull/5416), which is present in all versions since nix 2.9 (i.e. since it was added to nix at all)
* `fetchTree`, from 5 years ago, present since nix 2.4 (https://github.com/NixOS/nix/pull/3459)
