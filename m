From: "kybe236" <kybe236@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: follow some GitHub redirects for fetchFromGitHub
Date: Sat, 07 Nov 2026 23:30:05 +0000
Message-ID: <584737.c6714478449@nixpkgs.nixlore.dev>
In-Reply-To: <584737@nixpkgs.nixlore.dev>
References: <584737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584737#issuecomment-6714478449
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, some are marked as `unfree` or `broken` which is why they aren't in the cache which is why it can't compare to an existing derivation.
https://github.com/user-attachments/assets/b1985f01-3ee3-4308-8bc2-249e8fd97882

idk for what reason there is the hash mismatch tho. upstream might have changed the tag? I don't think we have a simple way to get the old version and compare it with the new one.
