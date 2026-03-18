From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix_required_mounts.py::symlink_parents returns non-existent paths
Date: Wed, 18 Mar 2026 09:13:50 +0000
Message-ID: <497824.c4080919704@nixpkgs.nixlore.dev>
In-Reply-To: <497824@nixpkgs.nixlore.dev>
References: <497824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/497824#issuecomment-4080919704
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The function `symlink_parents` could be renamed to `symlink_path_closure` as it tries to find all paths that need to be accessible transitively to access anything in that symlink.
