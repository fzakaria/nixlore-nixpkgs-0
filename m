From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: 258.2 -> 258.3
Date: Tue, 30 Dec 2025 22:12:42 +0000
Message-ID: <472183.c3700665302@nixpkgs.nixlore.dev>
In-Reply-To: <472183@nixpkgs.nixlore.dev>
References: <472183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472183#issuecomment-3700665302
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version bump here was trivial, you can just overlay that (https://wiki.nixos.org/wiki/Overlays).
For more complex systemd updates, it may make sense to patch nixpkgs (https://wiki.nixos.org/wiki/Nixpkgs/Patching_Nixpkgs), setting `systemd.package` to the systemd version of the PR tree (does not apply to dependent packages), or adding an overlay which replaces systemd with the version from the PR tree.
