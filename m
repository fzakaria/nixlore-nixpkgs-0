From: "parthiv-krishna" <parthiv-krishna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homepage-dashboard: improve cache directory patch
Date: Fri, 21 Nov 2025 08:20:13 +0000
Message-ID: <463671.c3561928380@nixpkgs.nixlore.dev>
In-Reply-To: <463671@nixpkgs.nixlore.dev>
References: <463671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463671#issuecomment-3561928380
X-GitHub-Login: parthiv-krishna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @parthiv-krishna, thanks for taking the time to fix the bug, I appreciate it. I can test this, but I have no clue how to point my nix flakes setup to your branch.

In your flake `inputs`, set `nixpkgs.url` to `"github:parthiv-krishna/nixpkgs/homepage-next-cache-fix"` . Then `nix flake update` and `nixos-rebuild test --flake .` (or `switch` instead of `test` if you want). Thanks for helping with testing :)

Perhaps try restarting the server / adjusting the configuration and rebuilding, and make sure that everything looks right in the loaded page and no warnings in the logs. 

Thanks for the help!
