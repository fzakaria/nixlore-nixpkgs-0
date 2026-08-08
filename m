From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "emacsPackages.wat-mode: switch to `nix-update-script`"
Date: Sat, 08 Aug 2026 17:36:46 +0000
Message-ID: <550498.c5227307691@nixpkgs.nixlore.dev>
In-Reply-To: <550498@nixpkgs.nixlore.dev>
References: <550498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550498#issuecomment-5227307691
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You should already notice that the update _fails_ with an error message. I do not quite understand what you are trying to get from the hash changed by a _failed_ update.

AAAAAh, i see the difference now: if the updater fails for the first time and leaves a temporary file behind, it'll merge it on the subsequent invocation.

tbf, that's one weird and confusing design
