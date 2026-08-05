From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glaze: 7.9.1 -> 8.0.0
Date: Wed, 05 Aug 2026 04:30:44 +0000
Message-ID: <548864.c5187557680@nixpkgs.nixlore.dev>
In-Reply-To: <548864@nixpkgs.nixlore.dev>
References: <548864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548864#issuecomment-5187557680
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Obviously broken updates shouldn't be merged @MiniHarinn.

my bad, this broke hyprland on master. Glaze v8 comes with memory-safety / security fixes, fwiw i think its worth a merge. I also confirmed that the api surface hyprland depends on did not change, so its will just be a trivial version boundary bump. 

Sorry about the breakage. In the future, I'll make sure to coordinate more before I make breaking changes.
