From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] radare2: 6.1.2 -> 6.1.4 , add updateScript, versionCheckHook
Date: Mon, 20 Apr 2026 07:21:51 +0000
Message-ID: <511014.c4278613231@nixpkgs.nixlore.dev>
In-Reply-To: <511014@nixpkgs.nixlore.dev>
References: <511014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511014#issuecomment-4278613231
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, I believe these two packages should be updated simultaneously if possible, although I'm not sure if updating them from one updateScript will work with nix-update and such. Is anything like that ever been done in Nixpkgs?

there are couple of instances where update scripts update multiple packages at once (godot,lean-modules). my proposal is to run update.sh of iaito at the end of radare2 with the new detected version of radare2 pinned.
