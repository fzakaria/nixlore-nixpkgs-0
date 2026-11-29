From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstatgrab: 0.92.1 -> 0.92.2
Date: Sun, 29 Nov 2026 19:28:07 +0000
Message-ID: <593372.c7261303379@nixpkgs.nixlore.dev>
In-Reply-To: <593372@nixpkgs.nixlore.dev>
References: <593372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593372#issuecomment-7261303379
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick search on discourse reveals that I should just have `with lib.licenses; [ lgpl21Plus gpl2Plus ]` without any `AND`/`OR` modifier.

> The reason that `meta.license` accepts a list is to mention the licenses for *different parts* of the same package.

[Source](https://discourse.nixos.org/t/compound-licenses/78532)
