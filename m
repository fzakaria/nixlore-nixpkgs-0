From: "stgraber" <stgraber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] nixos: Drop scripted stage 1
Date: Mon, 02 Nov 2026 17:17:22 +0000
Message-ID: <573038.c6583507895@nixpkgs.nixlore.dev>
In-Reply-To: <573038@nixpkgs.nixlore.dev>
References: <573038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573038#issuecomment-6583507895
X-GitHub-Login: stgraber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @stgraber This is because `nix-channel-init` requires sandboxing/namespacing (`security.nesting=true`) and the lxc-ci checks are not enabling nesting.
> 
> I'll look into some solutions to fix this, but even if merged today will take a few days to hit unstable.

I've temporarily disabled the logic that deletes builds that are older than 10 days as otherwise the Nix images would be getting deleted at this point :(
