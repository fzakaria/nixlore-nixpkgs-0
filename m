From: "baptiste0928" <baptiste0928@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.4.2 -> 1.4.4
Date: Sun, 01 Nov 2026 12:45:55 +0000
Message-ID: <577354.c6558126488@nixpkgs.nixlore.dev>
In-Reply-To: <577354@nixpkgs.nixlore.dev>
References: <577354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577354#issuecomment-6558126488
X-GitHub-Login: baptiste0928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI I tried using `nixpkgs-review-gha` to get the right hashes for all the dependent packages, but it didn't complete because the GHA runners ran out of memory. I didn't have time to try anything else.

Since this really affects only rebuilds and most packages are still available from the binary cache, I agree it's okay to merge now and update the hashes later (probably the next time each package gets an update). Especially given this contains a security update.
