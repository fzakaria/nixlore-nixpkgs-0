From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Migrate from fuse (2.x) to fuse3 (3.x)
Date: Tue, 21 Jul 2026 00:47:33 +0000
Message-ID: <526161.c5028917374@nixpkgs.nixlore.dev>
In-Reply-To: <526161@nixpkgs.nixlore.dev>
References: <526161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526161#issuecomment-5028917374
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* `ext4fuse`: https://github.com/gerard/ext4fuse/issues/86 👀
* `fuse-ext2`: No tracking issue, while there is https://github.com/alperakcan/fuse-ext2/pull/90 it suffered from the issue where force-pushing somehow made that PR closed. repo owner seems to active on GitHub
* `glusterfs`: https://github.com/gluster/glusterfs/issues/1985 No response at all ?? 😒
* `gphoto2fs`: https://github.com/NixOS/nixpkgs/pull/544229
* `libbde`: https://github.com/NixOS/nixpkgs/pull/544222
* `libguestfs`: https://github.com/libguestfs/libguestfs/issues/227
* `ocamlfuse`: no known Nixpkgs users, Since https://github.com/astrada/ocamlfuse/releases/tag/v3.10.0 renamed to the now current `ocamlPackages.fuse3` which binds to FUSE3. https://github.com/NixOS/nixpkgs/pull/544403
* `sbcl-cl-fuse`: no known Nixpkgs users, little is known about how to contact with the author
