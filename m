From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpvScripts.mpv-sub-select: init at 0-unstable-2025-04-04
Date: Thu, 12 Feb 2026 10:39:34 +0000
Message-ID: <489622.r3790128090@nixpkgs.nixlore.dev>
In-Reply-To: <489622@nixpkgs.nixlore.dev>
References: <489622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489622#pullrequestreview-3790128090
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, generally it looks good to me, but I would do a few chages:
- The commit `maintainers: add lovistovis` should be before `mpvScripts.mpv-sub-select: init at unstable-2025-04-04`
- The package's meta misses the maintainers field: `meta.maintainers = [ lib.maintainers.lovistovis ];`
- I'm not sure wether it's required, but I'd change the order of the inputs to `lib, buildLua, fetchFromGitHub, nix-update-script`

Regarding your note:
If the package does not work without any config, a default config should be added. (Maybe in the postInstall step?) But I'm not sure, how home-manager would handle it then.

Thank you for adding this, have a great day!
