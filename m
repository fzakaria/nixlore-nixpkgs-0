From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nodriver: fix non-utf-8 source byte for python 3.14
Date: Mon, 11 May 2026 19:19:53 +0000
Message-ID: <518690.c4424100808@nixpkgs.nixlore.dev>
In-Reply-To: <518690@nixpkgs.nixlore.dev>
References: <518690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518690#issuecomment-4424100808
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> nixpkgs-review refuses to run on this PR since it has a small problem with the diff:
> 
> ```
> UnicodeDecodeError: 'utf-8' codec can't decode byte 0xb1 in position 1237: invalid start byte
> ```

Proposed a fix for this upstream: https://github.com/Mic92/nixpkgs-review/pull/639
