From: "taku0" <taku0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgs/by-name/co*: use installFonts hook
Date: Tue, 24 Mar 2026 04:19:25 +0000
Message-ID: <502765.rc2978894117@nixpkgs.nixlore.dev>
In-Reply-To: <502765.patch.0b84fbbc359f@nixpkgs.nixlore.dev>
References: <502765@nixpkgs.nixlore.dev> <502765.patch.0b84fbbc359f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502765#discussion_r2978894117
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comic-neue/package.nix b/pkgs/by-name/co/comic-neue/package.nix

Add `output` attribute and copy documents to `$doc` output.

Example: https://github.com/NixOS/nixpkgs/pull/500553/changes#diff-2fa740991890f604df86aafabd8101e2510845fcaf17d6cfe14e8cd9b286c4bb
