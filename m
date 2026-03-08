From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.colcon: 0.19.0 -> 0.20.1
Date: Sun, 08 Mar 2026 19:02:16 +0000
Message-ID: <497963.c4019788639@nixpkgs.nixlore.dev>
In-Reply-To: <497963@nixpkgs.nixlore.dev>
References: <497963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497963#issuecomment-4019788639
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for responding here!
The functionality is already broken in nixpkgs, so all this PR does is update colcon to the latest version.

BTW, I also use nix-ros-overlay's colcon, the problem with it, though, is that some other packages in the repo also depend on setuptools. What ends up happening in nix-ros-overlay is that colcon uses the older version of setuptools while the other packages use the latest versions. This causes my development environments to fail due to two versions of setuptools.
