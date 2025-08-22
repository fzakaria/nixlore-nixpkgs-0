From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seafile: drop
Date: Fri, 22 Aug 2025 05:10:09 +0000
Message-ID: <435059.rc2292707556@nixpkgs.nixlore.dev>
In-Reply-To: <435059.patch.ca4e6b47aa4e@nixpkgs.nixlore.dev>
References: <435059@nixpkgs.nixlore.dev> <435059.patch.ca4e6b47aa4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435059#discussion_r2292707556
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seafile-server/package.nix b/pkgs/by-name/se/seafile-server/package.nix

This should have a `throw` line in `pkgs/top-level/aliases.nix`
