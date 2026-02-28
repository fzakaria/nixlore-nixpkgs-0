From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: navidrome
Date: Sat, 28 Feb 2026 01:24:55 +0000
Message-ID: <481611.c3975971555@nixpkgs.nixlore.dev>
In-Reply-To: <481611@nixpkgs.nixlore.dev>
References: <481611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481611#issuecomment-3975971555
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Guessing (need to find out for sure) that unstable has [the fix](https://github.com/golang/go/commit/28fbdf7acb4146b5bc3d88128e407d1344691839)

No, unstable is now broken too (same error).
unstable staging merges take a longer time to cascade down, so it's the same issue.
