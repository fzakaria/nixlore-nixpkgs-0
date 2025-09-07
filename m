From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve-utils: Add attr for fixups on the resholved derivation
Date: Sun, 07 Sep 2025 17:39:00 +0000
Message-ID: <439997.r3194528558@nixpkgs.nixlore.dev>
In-Reply-To: <439997@nixpkgs.nixlore.dev>
References: <439997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439997#pullrequestreview-3194528558
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think I want to treat this like resholve was also a declared phase and just call this `postResholve`.

I don't really anticipate changing the phase resholve runs in, but the use of fixup is a bit of a legacy implementation detail from when it used a single derivation. If we avoid coupling to the phase name, we can probably change phases without breaking consumers if someone finds a good reason to do so.
