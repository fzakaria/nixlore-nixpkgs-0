From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] super-productivity: 18.5.0 -> 18.12.0
Date: Wed, 10 Jun 2026 09:21:31 +0000
Message-ID: <527809.c4668561550@nixpkgs.nixlore.dev>
In-Reply-To: <527809@nixpkgs.nixlore.dev>
References: <527809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527809#issuecomment-4668561550
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry to spam a bunch of commits, but I think it is fixed now.
The fetcher issue was caused by the non-deterministic output of `find`, which was fixed by adding a `sort`.
I also had to downgrade the Node.js version to 22 to fix Darwin build errors.
@tebriel, can you try building the package again?
