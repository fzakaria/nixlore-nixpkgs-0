From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch with --target-host stuck at copying files
Date: Fri, 07 Nov 2025 09:39:03 +0000
Message-ID: <459273.c3501522843@nixpkgs.nixlore.dev>
In-Reply-To: <459273@nixpkgs.nixlore.dev>
References: <459273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459273#issuecomment-3501522843
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ControlPersist` thing is a default:

https://github.com/NixOS/nixpkgs/blob/fc8f3848a04fa83e8de1f26f09fd4006143c0429/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py#L22

Anyway good find, the fix can be tracked via https://nixpkgs-tracker.ocfox.me/?pr=450658.
