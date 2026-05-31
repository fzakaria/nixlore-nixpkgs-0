From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proxmox-auto-install-assistant: 9.1.6 -> 9.2.5
Date: Sun, 31 May 2026 01:42:25 +0000
Message-ID: <525252.r4396244900@nixpkgs.nixlore.dev>
In-Reply-To: <525252@nixpkgs.nixlore.dev>
References: <525252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525252#pullrequestreview-4396244900
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
--------- Impacted packages on 'x86_64-linux' ---------
1 package updated:
proxmox-auto-install-assistant (9.1.6 → 9.2.5)


$ nix build --file /nix/store/bngr2fmvjxcpqxfx281qlr1wlv7684sf-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/illustris/.cache/nixpkgs-review/pr-525252/nixpkgs nixpkgs-overlays=/tmp/nix-shell-2520479-0/tmpjgkp_2t6' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/illustris/.cache/nixpkgs-review/pr-525252/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-2520479-0/tmpalfgkecn.nix --argstr attrs-path /home/illustris/.cache/nixpkgs-review/pr-525252/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/525252
--------- Report for 'x86_64-linux' ---------
1 package built:
proxmox-auto-install-assistant
```

I also manually tested building a custom ISO. Works.

Reviewed-by: illustris <illustris@users.noreply.github.com>
