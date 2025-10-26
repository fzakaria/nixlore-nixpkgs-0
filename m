From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stellarium, qt6Packages.qxlsx: fix build and migrate stellarium to pkgs/by-name
Date: Sun, 26 Oct 2025 19:45:45 +0000
Message-ID: <454427.c3448863724@nixpkgs.nixlore.dev>
In-Reply-To: <454427@nixpkgs.nixlore.dev>
References: <454427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454427#issuecomment-3448863724
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @magicquark, it seems that your last batch of commits have still some mix of the `by/name` migration and the update to `qt6` (both on the same commit).

@panchoh  By this, do you mean how `qtbase` has become `qt6.base`, and similar changes?

If so, I have not updated it to `qt6` as `all-packages.nix` used `stellarium = qt6Packages.callPackage ../applications/science/astronomy/stellarium { };`. The rename is required when migrating to the best of my understanding.

> Also, I’d suggest to put the fix first and the path migration second, since it it is preferrable to migrate something that actually builds.

I will make this change.
