From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] various: reduce // merges, optimize ++ chains across hot paths
Date: Sun, 05 Apr 2026 00:58:54 +0000
Message-ID: <506793.rc3036242842@nixpkgs.nixlore.dev>
In-Reply-To: <506793.patch.d6d58a85e1bf@nixpkgs.nixlore.dev>
References: <506793@nixpkgs.nixlore.dev> <506793.patch.d6d58a85e1bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506793#discussion_r3036242842
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix

Check if this is true. I suspect it's totally false, and it's always a list.
