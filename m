From: "vmfunc" <vmfunc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strawberry-browser: init at 0.1.11
Date: Fri, 19 Jun 2026 19:40:51 +0000
Message-ID: <532910.c4754270732@nixpkgs.nixlore.dev>
In-Reply-To: <532910@nixpkgs.nixlore.dev>
References: <532910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532910#issuecomment-4754270732
X-GitHub-Login: vmfunc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @NickCao, this one's green now, the earlier red was just the cache.nixos.org nar poisoning (hydra#1804), not the package. heads up it's a new pkg this time, not a sif bump, strawberry-browser, an unfree notarized darwin app. i shipped it as a developer id dmg so it just drops the prebuilt Strawberry.app into $out/Applications with dontFixup to keep the signature valid. body has the codesign --deep --strict + gatekeeper checks if you wanna eyeball it. 

no rush, whenever you get a sec.
