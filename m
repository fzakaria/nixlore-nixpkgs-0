From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode-desktop: init at 1.1.41
Date: Mon, 12 Jan 2026 17:50:11 +0000
Message-ID: <479132.rc2683287796@nixpkgs.nixlore.dev>
In-Reply-To: <479132.r3651952994@nixpkgs.nixlore.dev>
References: <479132@nixpkgs.nixlore.dev> <479132.r3651952994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479132#discussion_r2683287796
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix

I would prefer if you could make a separate PR for those changes. So, most of the comments about this file are just info.

Generally, I'm still looking for a solution to build a compiled binary (use the normal build script instead of the bundle script, see https://github.com/oven-sh/bun/issues/24645). However, I'm not sure if that would work with this package.
