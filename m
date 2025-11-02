From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate-ff: drop
Date: Sun, 02 Nov 2025 04:14:02 +0000
Message-ID: <457684.rc2484178887@nixpkgs.nixlore.dev>
In-Reply-To: <457684.patch.b6004c3657d7@nixpkgs.nixlore.dev>
References: <457684@nixpkgs.nixlore.dev> <457684.patch.b6004c3657d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457684#discussion_r2484178887
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

This needs an entry in `aliases.nix`; it should probably either be a `lib.warnOnInstantiate` pointing to `curl-impersonate`, or, since the command names are slightly different, a `throw` explaining to use it instead.
