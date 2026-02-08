From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-fhsenv-bubblewrap: bad directory pattern match
Date: Sun, 08 Feb 2026 02:51:59 +0000
Message-ID: <487629.c3865996435@nixpkgs.nixlore.dev>
In-Reply-To: <487629@nixpkgs.nixlore.dev>
References: <487629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487629#issuecomment-3865996435
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my setup this matches incorrectly if dir="/s" because ignored contains /sbin

This should be fine, as `/sbin` is always supposed to be a link to `/bin` inside a derivation. If the two directories differ, then the derivation needs fixing.

Also, please do update to a supported version of NixOS, or make sure that machine has no way of reaching the Internet.
