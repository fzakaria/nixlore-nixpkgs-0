From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: default for users.users.<name>.autoSubUidGidRange incorrect
Date: Wed, 05 Nov 2025 08:12:22 +0000
Message-ID: <459079.c3495906978@nixpkgs.nixlore.dev>
In-Reply-To: <459079@nixpkgs.nixlore.dev>
References: <459079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459079#issuecomment-3495906978
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, so the 'default default' is `false` (https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/config/users-groups.nix#L328) but indeed that changes based on all kinds of conditions.

I agree this is probably best solved by explaining more about this logic in the description. That'd be a nixpkgs change. Do you want me to move this issue to that repository?
