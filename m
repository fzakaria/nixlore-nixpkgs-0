From: "0xErwin1" <0xErwin1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cartero: 0.2.2 -> 0.2.4
Date: Thu, 21 Aug 2025 17:12:30 +0000
Message-ID: <434071.c3211454273@nixpkgs.nixlore.dev>
In-Reply-To: <434071@nixpkgs.nixlore.dev>
References: <434071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434071#issuecomment-3211454273
X-GitHub-Login: 0xErwin1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amerinor01  Thanks for the review.

I applied the suggested changes:
- Removed unnecessary `graphene` and `gdk-pixbuf` since they aren’t required on Linux.
- Unifed `openssl`/`openssl_3` to just `openssl`.
- Cleaned up duplicate inputs.

Initially, I based the update on the cartero's flake, so I added more dependencies than necessary.
Regarding macOS support. Unfortunately I can’t test or maintain a Darwin build since I don’t have a macOS environment. I’ll keep my focus on Linux (x86_64 and aarch64).
