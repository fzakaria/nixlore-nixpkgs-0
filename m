From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: create custom profile directory on set_profile()
Date: Sat, 29 Aug 2026 15:22:28 +0000
Message-ID: <557723.r5058457494@nixpkgs.nixlore.dev>
In-Reply-To: <557723@nixpkgs.nixlore.dev>
References: <557723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557723#pullrequestreview-5058457494
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can confirm this fixes the issue for me,
I tried running: `nix run 'github:thiagokokada/nixpkgs/fix-557687#nixos-rebuild-ng' -- -S --keep-going  --target-host marco@vm-nixos boot --profile-name
 "unstable" --flake ".#vm-nixos-unstable" --debug --no-reexec`
which succeeded.

Reviewed-by: theCapypara <theCapypara@users.noreply.github.com>
