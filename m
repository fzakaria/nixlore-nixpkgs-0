From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] guestfs-tools: 1.52.3 -> 1.54.0, add nix+9p based variant
Date: Tue, 07 Apr 2026 04:42:35 +0000
Message-ID: <507367.c4196500660@nixpkgs.nixlore.dev>
In-Reply-To: <507367@nixpkgs.nixlore.dev>
References: <507367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507367#issuecomment-4196500660
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
--------- Impacted packages on 'x86_64-linux' ---------
3 packages added:
guestfs-tools-nix (init at 1.54.0) libguestfs-with-appliance-nix (init at 1.58.1) libguestfs-appliance-nix (init at 1.58.1)

8 packages updated:
diffoscope guestfs-tools (1.52.3 → 1.54.0) python313Packages.guestfs (1.56.2 → 1.58.1) libguestfs (1.56.2 → 1.58.1) python314Packages.guestfs (1.56.2 → 1.58.1) libguestfs-with-appliance (1.56.2 → 1.58.1) vagrant virt-v2v

evaluation warning: libguestfs has a different version than libguestfs-appliance (1.58.1 > 1.56.0), runtime errors may occur!

$ nix build --file /nix/store/bngr2fmvjxcpqxfx281qlr1wlv7684sf-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/illustris/.cache/nixpkgs-review/rev-4966c0c32b67c080214342e66ff3ea54c2a1997a-1/nixpkgs nixpkgs-ove
rlays=/tmp/nix-shell-3827300-0/tmpfceewye0' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/illustris/.cac
he/nixpkgs-review/rev-4966c0c32b67c080214342e66ff3ea54c2a1997a-1/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-3827300-0/tmpg463ya1s.nix --argstr attrs-path /home/illustris/.cache/nixpkgs-review/rev-4966c0c32b67c080214342e66ff3ea54c2a1997a-1/attrs.nix
evaluation warning: libguestfs has a different version than libguestfs-appliance (1.58.1 > 1.56.0), runtime errors may occur!
--------- Report for 'x86_64-linux' ---------
24 packages built:
diffoscope diffoscope.dist diffoscope.man guestfs-tools guestfs-tools-nix libguestfs libguestfs-appliance-nix libguestfs-with-appliance libguestfs-with-appliance-nix libguestfs-with-appliance-nix.guestfsd libguestfs-with-appliance-nix.init libguestfs-with-appliance-nix.ude
v libguestfs-with-appliance.guestfsd libguestfs-with-appliance.init libguestfs-with-appliance.udev libguestfs.guestfsd libguestfs.init libguestfs.udev python314Packages.guestfs python314Packages.guestfs.guestfsd python314Packages.guestfs.init python314Packages.guestfs.udev
 vagrant virt-v2v
 ```
