From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] vicinae: Added vicinae
Date: Wed, 08 Oct 2025 15:16:18 +0000
Message-ID: <449957.rc2414220796@nixpkgs.nixlore.dev>
In-Reply-To: <449957.r3315349746@nixpkgs.nixlore.dev>
References: <449957@nixpkgs.nixlore.dev> <449957.r3315349746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449957#discussion_r2414220796
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vicinae/package.nix b/pkgs/by-name/vi/vicinae/package.nix

now onto the code itself:
1. simply adding a package recipe isn't enough, isn't not used anywhere in Nixpkgs. Recipes in dirs other than `by-name` must be initiated in `pkgs/top-level/all-packages.nix`
2. BUT! if you actually read the contributing docs, you'd see that `by-name` is preferred currently for standalone programs: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#category-hierarchy. It populates `pkgs` automatically and doesn't need extra initiation, your job is to just `mkdir -p pkgs/by-name/vi/vicinae` and `git mv THIS_FILE pkgs/by-name/vi/vicinae/package.nix`
