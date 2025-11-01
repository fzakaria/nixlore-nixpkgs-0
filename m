From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Reapply "stdenv: Add CPE fields to meta"
Date: Sat, 01 Nov 2025 13:05:53 +0000
Message-ID: <439074.c3476360970@nixpkgs.nixlore.dev>
In-Reply-To: <439074@nixpkgs.nixlore.dev>
References: <439074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439074#issuecomment-3476360970
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This feature seems very half baked:
- It has no internal usage & is pure overhead at the moment
- The design looks overly memory intensive (way too many attrsets all over the place)

I'm not opposed to the feature as such, but it needs to go back to the drawing board.
I want to revert this before it goes into 25.11.
