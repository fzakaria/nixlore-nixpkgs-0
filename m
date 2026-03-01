From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openra_2019
Date: Sun, 01 Mar 2026 14:17:01 +0000
Message-ID: <473026.c3980060996@nixpkgs.nixlore.dev>
In-Reply-To: <473026@nixpkgs.nixlore.dev>
References: <473026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473026#issuecomment-3980060996
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are correct, I got stale result from my cache. Fixed by building with `--check`. Looking deeper into the derivation, I actually have no clue, where the error happens.
