From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.willow: 1.9.0 -> 1.11.0, with lib refactor, adopt, remove invalid test skips
Date: Fri, 18 Jul 2025 13:58:22 +0000
Message-ID: <426297.rc2216112367@nixpkgs.nixlore.dev>
In-Reply-To: <426297.patch.3fbea50a3ca4@nixpkgs.nixlore.dev>
References: <426297@nixpkgs.nixlore.dev> <426297.patch.3fbea50a3ca4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426297#discussion_r2216112367
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/willow/default.nix b/pkgs/development/python-modules/willow/default.nix

`defusedxml` doesn't need to be relaxed anymore.
