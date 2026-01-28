From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aliyunpan: init at 0.3.7
Date: Wed, 28 Jan 2026 16:13:39 +0000
Message-ID: <483949.rc2737400096@nixpkgs.nixlore.dev>
In-Reply-To: <483949.patch.74cc2f96699f@nixpkgs.nixlore.dev>
References: <483949@nixpkgs.nixlore.dev> <483949.patch.74cc2f96699f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483949#discussion_r2737400096
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/aliyunpan/package.nix b/pkgs/by-name/al/aliyunpan/package.nix

Upstream build script [installs additional files][1].  Probably we should install `assets/sync_drive`.  In addition, `README.md`, `manual.md` and `plugin_manual.md` are good to have.

[1]: https://github.com/tickstep/aliyunpan/blob/9fa547ddc8b5417b3b869812eac454398d372a37/build.sh#L77-L82
