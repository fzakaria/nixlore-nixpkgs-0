From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nodejs: re-introduce `nodejs.src`"
Date: Wed, 20 May 2026 13:48:58 +0000
Message-ID: <522226.r4329088034@nixpkgs.nixlore.dev>
In-Reply-To: <522226@nixpkgs.nixlore.dev>
References: <522226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522226#pullrequestreview-4329088034
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm fine with this change as noted earlier in https://github.com/NixOS/nixpkgs/pull/501357#issuecomment-4320113850

It would be nice to document the knowledge from https://github.com/NixOS/nixpkgs/pull/503386#discussion_r3125354184 more clearly, that you recommend packages to prefer nodejs-slim over nodejs. This doesn't seem to be mentioned anywhere in https://nixos.org/manual/nixpkgs/unstable and it does still have a bunch of references to `nodejs`.

Reviewed-by: raboof <raboof@users.noreply.github.com>
