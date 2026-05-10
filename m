From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nodriver: fix non-utf-8 source byte for python 3.14
Date: Sun, 10 May 2026 22:02:55 +0000
Message-ID: <518690.r4259976731@nixpkgs.nixlore.dev>
In-Reply-To: <518690@nixpkgs.nixlore.dev>
References: <518690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518690#pullrequestreview-4259976731
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Inspected the hex diff. In hexadecimal, we're going from `b1` to `c2b1`, which is the correct UTF-8 representation of `±`. → Diff LGTM
- Verified that both of `python3{13,14}Packages.nodriver` build on `x86_64-linux`

Reviewed-by: thunze <thunze@users.noreply.github.com>
