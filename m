From: "claymorwan" <claymorwan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: droidcam-obs: plugin doesn't load because of libvacodec version too high
Date: Sun, 07 Dec 2025 23:03:54 +0000
Message-ID: <468755.c3623710941@nixpkgs.nixlore.dev>
In-Reply-To: <468755@nixpkgs.nixlore.dev>
References: <468755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468755#issuecomment-3623710941
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried that first one already but apparently the repo's latest commit was before the latest so no luck here

i patching it's probably a good idea but tbh i don't really know how to work with patches and C is by far not the language im the best at
alternatively i can also report it to the dev and see if they can fix it

also idk abt anything derivation, still too new at Nix to even know how that works so idk if i can be of much help here either

> If there's multiple apps that break from having too new of libvacodec, maybe we could re-introduce the old derivation for migration purposes, keeping both old and new versions together.

ya that could work, tho i think it would mean lowering it for obs since it's the one asking for a too new version
