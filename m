From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libp11: 0.4.18 -> 0.4.21
Date: Mon, 07 Sep 2026 10:25:51 +0000
Message-ID: <560647.c5569219990@nixpkgs.nixlore.dev>
In-Reply-To: <560647@nixpkgs.nixlore.dev>
References: <560647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560647#issuecomment-5569219990
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we want to wait until there's a stable release on this one. The alternative is just pulling the one patch we need in `patches`. But in any case it is uncommon to update to an unstable version in nixpkgs unless the unstable version is the only available, and much more common to cherry pick a patch.

Do you know what the situation is? Is there a way we can apply just the fix for libp11#676 to 0.4.20?
