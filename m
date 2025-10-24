From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgs/ceph: move to by-name
Date: Fri, 24 Oct 2025 10:17:12 +0000
Message-ID: <455186.c3442356440@nixpkgs.nixlore.dev>
In-Reply-To: <455186@nixpkgs.nixlore.dev>
References: <455186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455186#issuecomment-3442356440
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are happy.
Please do not ask me why GitHub decides to show the *package.nix*/*default.nix* as deleted and added with different line count, git shows it as:

```diff
diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/by-name/ce/ceph/package.nix
similarity index 100%
rename from pkgs/tools/filesystems/ceph/default.nix
rename to pkgs/by-name/ce/ceph/package.nix
```

Does this need a changelog entry?
The only thing affected by this change at large are users with *override*s for lua/fmt/arrow-cpp, so I'm not sure.

cc @nh2
