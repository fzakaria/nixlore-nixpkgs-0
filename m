From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2025.20260202 -> 2025-final
Date: Tue, 03 Mar 2026 07:54:22 +0000
Message-ID: <495954.c3989334179@nixpkgs.nixlore.dev>
In-Reply-To: <495954@nixpkgs.nixlore.dev>
References: <495954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495954#issuecomment-3989334179
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notes about the current failures:
```
/nix/store/9vlc6dn7c04gd1ldkz5my16y6vmr3xhi-bash-5.3p9/bin/bash: line 2: /bin/ls: No such file or directory
```
while building asymptote is probably not good.

There are also still packages using `texlive.combine`
https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+texlive.combine&type=code
We'll need to convert those.
