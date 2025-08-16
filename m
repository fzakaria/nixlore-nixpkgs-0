From: "sylfn" <sylfn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] recordbox: 0.10.3 -> 0.10.4
Date: Sat, 16 Aug 2025 06:34:50 +0000
Message-ID: <434018.c3193443179@nixpkgs.nixlore.dev>
In-Reply-To: <434018@nixpkgs.nixlore.dev>
References: <434018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434018#issuecomment-3193443179
X-GitHub-Login: sylfn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.10.4 will be broken with [external jxl cover files](https://codeberg.org/edestcroix/Recordbox/pulls/181) because recordbox can't find `glycin-loaders`. It was broken before, but probably not that evident.

For local development I just copied hack from loupe (https://github.com/NixOS/nixpkgs/blob/b6b47963d86aca847fe9754627b1f20f5fd0181d/pkgs/by-name/lo/loupe/package.nix#L60-L74).

Also, 0.10.4 is now released: [release notes](https://codeberg.org/edestcroix/Recordbox/releases/tag/v0.10.4)
