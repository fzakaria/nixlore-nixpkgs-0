From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Fri, 27 Mar 2026 17:50:00 +0000
Message-ID: <503451.rc3002376365@nixpkgs.nixlore.dev>
In-Reply-To: <503451.rc2998735061@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.rc2998735061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3002376365
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

I was thinking about that last night as well, and whether it would make sense to migrate the older versions from `pkgs/top-level` to `pkgs/by-name` in separate, sequential PRs

I went the route of removing the `bitwig-studio` binding in `pkgs/top-level/all-packages.nix` as you suggested
