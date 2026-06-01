From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: 0.25.1 -> 0.26.0
Date: Mon, 01 Jun 2026 18:52:52 +0000
Message-ID: <524500.r4403829209@nixpkgs.nixlore.dev>
In-Reply-To: <524500@nixpkgs.nixlore.dev>
References: <524500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524500#pullrequestreview-4403829209
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
--------- Impacted packages on 'x86_64-linux' ---------
2 packages updated:
bpftrace (0.25.1 → 0.26.0) fence


$ nix build --file /nix/store/bngr2fmvjxcpqxfx281qlr1wlv7684sf-nixpkgs-review-3.4.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/illustris/.cache/nixpkgs-review/pr-524500-1/nixpkgs nixpkgs-overlays=/tmp/nix-shell-3106037-0/tmp_skkhbo8' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/illustris/.cache/nixpkgs-review/pr-524500-1/nixpkgs --argstr nixpkgs-config-path /tmp/nix-shell-3106037-0/tmp75f_s2fk.nix --argstr attrs-path /home/illustris/.cache/nixpkgs-review/pr-524500-1/attrs.nix

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/524500
--------- Report for 'x86_64-linux' ---------
3 packages built:
bpftrace bpftrace.man fence
```

Also did some manual tests. LGTM

Reviewed-by: illustris <illustris@users.noreply.github.com>
