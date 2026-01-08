From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sd-image: mark the firmware partition as bootable, not root
Date: Thu, 08 Jan 2026 20:19:14 +0000
Message-ID: <477779.r3641112558@nixpkgs.nixlore.dev>
In-Reply-To: <477779@nixpkgs.nixlore.dev>
References: <477779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477779#pullrequestreview-3641112558
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

While unverified, it is quite likely this will break the image... as long as `extlinux.conf` is still in the rootfs.
