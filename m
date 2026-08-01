From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/userborn: import legacy /var/lib/nixos state on first run
Date: Sat, 01 Aug 2026 22:33:32 +0000
Message-ID: <510342.rc3696812949@nixpkgs.nixlore.dev>
In-Reply-To: <510342.patch.3d3e3dbfc497@nixpkgs.nixlore.dev>
References: <510342@nixpkgs.nixlore.dev> <510342.patch.3d3e3dbfc497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510342#discussion_r3696812949
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/userborn-migration.nix b/nixos/tests/userborn-migration.nix

Can you please add this to `userborn.passthru.tests` so we make sure to test it when we update Userborn.
