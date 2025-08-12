From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/minfeatures: init from minver.nix
Date: Tue, 12 Aug 2025 11:24:58 +0000
Message-ID: <433057.c3178914707@nixpkgs.nixlore.dev>
In-Reply-To: <433057@nixpkgs.nixlore.dev>
References: <433057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433057#issuecomment-3178914707
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One example where we certainly didn't support all intermediate versions: From NixOS 24.11 on, we bumped minver to 2.3.17 to support zstd compressed binary artifacts. That doesn't mean that Nix 2.4, 2.5, ... etc. all support these, though. So we were essentially already breaking the minver promise for a long time.

AFAIK zstd support was introduced when nix moved to libarchive, which was in 2.4.
