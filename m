From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] john: fix hash mismatch on source
Date: Sat, 27 Sep 2025 21:48:19 +0000
Message-ID: <446519.rc2384352727@nixpkgs.nixlore.dev>
In-Reply-To: <446519.rc2384196423@nixpkgs.nixlore.dev>
References: <446519@nixpkgs.nixlore.dev> <446519.rc2384196423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446519#discussion_r2384352727
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/john/package.nix b/pkgs/by-name/jo/john/package.nix

Relevant discussion on the topic: https://github.com/NixOS/nixpkgs/pull/318620#discussion_r1649270210
TL;DR the version name is taken from https://github.com/openwall/john-packages/releases/tag/rolling-2404, but that repo doesn't host the source code
