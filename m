From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: add MODULE_DECOMPRESS to common-config.nix
Date: Wed, 05 Aug 2026 06:28:33 +0000
Message-ID: <546157.c5188358380@nixpkgs.nixlore.dev>
In-Reply-To: <546157@nixpkgs.nixlore.dev>
References: <546157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546157#issuecomment-5188358380
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If we think it's more reasonable to just go through and fix these things one by one, as maintainers notice the problem, that's fine too. I just thought it might make more sense to take a second stab at it after building all the module packages and comprehensively checking which ones need to be fixed; there shouldn't be so many that this would be a major task.

It's probably worth a release notes entry mentioning for users packaging modules outside of nixpkgs that this is a breaking change as well, that's my bad.
