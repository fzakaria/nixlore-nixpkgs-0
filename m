From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: Override arrow-cpp 24 -> 23 to fix build
Date: Thu, 16 Jul 2026 14:06:16 +0000
Message-ID: <542348.r4714477536@nixpkgs.nixlore.dev>
In-Reply-To: <542348@nixpkgs.nixlore.dev>
References: <542348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542348#pullrequestreview-4714477536
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The *overrideAttrs* should probably be dropped in favour of copying the last revision of it over (`git show c07b089cad35d800b889c8a65e98d939513ff209^:pkgs/by-name/ar/arrow-cpp/package.nix > pkgs/by-name/ce/ceph/arrow-cpp.nix`).

My other comment is sort debatable and not a blocker.
