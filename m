From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f2: 2.2.2 -> 2.2.3
Date: Fri, 23 Oct 2026 01:34:41 +0000
Message-ID: <561310.c6355258039@nixpkgs.nixlore.dev>
In-Reply-To: <561310@nixpkgs.nixlore.dev>
References: <561310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561310#issuecomment-6355258039
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
       > curl: (22) The requested URL returned error: 404
       > Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
       >
       >   0      0   0      0   0      0      0      0                              0
       >   0      0   0      0   0      0      0      0                              0
       >   0      0   0      0   0      0      0      0                              0
       >
       >   0      0   0      0   0      0      0      0                              0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run:
         nix log /nix/store/9ywblxxxwzs6l4ah5hxd61prdw96j1zs-source.drv
error: Cannot build '/nix/store/ipyp6f05zq8vqisw9gppjmbj30irv7a9-f2-2.2.3.drv'.
```

Looks like the version was rolled back.
