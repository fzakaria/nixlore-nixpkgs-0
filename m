From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fleet-{desktop,orbit}: init at 1.55.0
Date: Sat, 06 Jun 2026 21:08:34 +0000
Message-ID: <525702.rc3368237404@nixpkgs.nixlore.dev>
In-Reply-To: <525702.patch.b2a077778ebe@nixpkgs.nixlore.dev>
References: <525702@nixpkgs.nixlore.dev> <525702.patch.b2a077778ebe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525702#discussion_r3368237404
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fleet-orbit/0001-orbit-nixos.patch b/pkgs/by-name/fl/fleet-orbit/0001-orbit-nixos.patch
> @@ -0,0 +1,60 @@
> [...]
> ++		"#!/bin/zsh":              "#!/run/current-system/sw/bin/zsh",
> ++		"#!/usr/bin/env bash":     "#!/run/current-system/sw/bin/bash",
> ++		"#!/usr/bin/env sh":       "#!/run/current-system/sw/bin/sh",
> ++		"#!/usr/bin/env zsh":      "#!/run/current-system/sw/bin/zsh",
> ++		"#!/usr/bin/python":       "#!/run/current-system/sw/bin/python",
> ++		"#!/usr/bin/python3":      "#!/run/current-system/sw/bin/python3",
> ++		"#!/usr/bin/env python":   "#!/run/current-system/sw/bin/python",
> ++		"#!/usr/bin/env python3":  "#!/run/current-system/sw/bin/python3",

/usr/bin/env should work the same on nixos as on other distros.
