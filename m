From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic-greeter: add cosmic icons
Date: Sat, 23 May 2026 06:06:51 +0000
Message-ID: <523250.c4524360535@nixpkgs.nixlore.dev>
In-Reply-To: <523250@nixpkgs.nixlore.dev>
References: <523250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523250#issuecomment-4524360535
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We do wrap the `cosmic-greeter` derivation's binaries to provide `${cosmic-icons}/share` in `XDG_DATA_DIRS`. Why doesn't that work? Though, I'll have to say that I'm a little rusty on how `libcosmicAppHook` works.
