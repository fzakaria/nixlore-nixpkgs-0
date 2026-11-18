From: "rollf" <rollf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corretto: update 11, 17, 21 and 25 for CVE-2026-114938
Date: Wed, 18 Nov 2026 13:07:30 +0000
Message-ID: <589861.c6979455676@nixpkgs.nixlore.dev>
In-Reply-To: <589861@nixpkgs.nixlore.dev>
References: <589861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589861#issuecomment-6979455676
X-GitHub-Login: rollf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I run `nixpkgs-review` locally on 901a5c2b86d03f8c15fc6d0e5606e5a270c509ba:

```
Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/589861
--------- Report for 'x86_64-linux' ---------
2 packages failed to build:
corretto21 corretto25

1 package built:
corretto17

Logs can be found under:
/home/rollf/.cache/nixpkgs-review/pr-589861/logs

$ /nix/store/yhr7fyambqxzwvr8z3scq302vdc2dyzp-nix-2.34.9/bin/nix-shell --argstr local-system x86_64-linux --argstr nixpkgs-path /home/rollf/.cache/nixpkgs-review/pr-589861/nixpkgs --argstr nixpkgs-config-path /tmp/tmpktnn68hi.nix --argstr attrs-path /home/rollf/.cache/nixpkgs-review/pr-589861/attrs.nix --nix-path 'nixpkgs=/home/rollf/.cache/nixpkgs-review/pr-589861/nixpkgs nixpkgs-overlays=/tmp/tmpxp3l6md_' /nix/store/9vjsyqlfmm4nxz0blr3kbkv129n3zndg-nixpkgs-review-3.9.0/lib/python3.13/site-packages/nixpkgs_review/nix/review-shell.nix
```

I'll see whether I can fix this independently.
