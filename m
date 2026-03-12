From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shira: 1.7.1-unstable-2025-08-31 -> 1.8.2
Date: Thu, 12 Mar 2026 16:04:57 +0000
Message-ID: <497114.rc2925727070@nixpkgs.nixlore.dev>
In-Reply-To: <497114.rc2925687519@nixpkgs.nixlore.dev>
References: <497114@nixpkgs.nixlore.dev> <497114.rc2925687519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497114#discussion_r2925727070
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shira/package.nix b/pkgs/by-name/sh/shira/package.nix

`meta.platforms` is provided by `buildPython(Application|Package)`, which defaults to the current python3 interpreter's `meta.platforms`. If there is no need to set it explicitly (e.g. Linux-only program), then this is fine.
