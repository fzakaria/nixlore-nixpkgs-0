From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.blivet: fix dbus dependency
Date: Tue, 24 Mar 2026 05:00:18 +0000
Message-ID: <501855.rc2978996226@nixpkgs.nixlore.dev>
In-Reply-To: <501855.rc2977875979@nixpkgs.nixlore.dev>
References: <501855@nixpkgs.nixlore.dev> <501855.rc2977875979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501855#discussion_r2978996226
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/blivet/default.nix b/pkgs/development/python-modules/blivet/default.nix

That looks like a libblockdev compatibility issue, possibly a new unrelated issue.
