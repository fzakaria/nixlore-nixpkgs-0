From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv{,-unwrapped,Scripts}: move to by-name
Date: Sun, 28 Dec 2025 11:01:20 +0000
Message-ID: <474601.rc2649629530@nixpkgs.nixlore.dev>
In-Reply-To: <474601.rc2649510034@nixpkgs.nixlore.dev>
References: <474601@nixpkgs.nixlore.dev> <474601.rc2649510034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474601#discussion_r2649629530
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/wrapper.nix b/pkgs/applications/video/mpv/wrapper.nix

I only stumbled across svp, but will look at it again.
I'll add it to the changelog.

The other review also noted that custom overrides are affected.
So an alias that throws an error would be good to.

Or I'll add the wrapper and scripts passthru back?
