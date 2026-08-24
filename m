From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pages.services.default: init
Date: Mon, 24 Aug 2026 11:03:33 +0000
Message-ID: <554366.r5007028979@nixpkgs.nixlore.dev>
In-Reply-To: <554366@nixpkgs.nixlore.dev>
References: <554366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554366#pullrequestreview-5007028979
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice port! Some comments, and the checklist seems to check out!

- [x] Has a NixOS VM test
- [x] Has a `meta.maintainers` attribute
- [x] Systemd-specific definitions are behind `optionalAttrs (options ? systemd)` to promote portability.
- [x] `_class = "service"`
- [x] Modular services provided through `passthru.services` must override the default of the package option using `finalAttrs.finalPackage`
- [x] Is the modular services infrastructure sufficient for this service? If one or more features are not covered, comment in https://github.com/NixOS/nixpkgs/issues/428084
- [x] Has been added to `nixos/modules/misc/documentation/modular-services.nix`
