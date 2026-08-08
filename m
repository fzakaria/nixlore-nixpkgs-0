From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] kdePackages.kdenlive: add darwin support
Date: Sat, 08 Aug 2026 22:00:50 +0000
Message-ID: <550592.c5228398425@nixpkgs.nixlore.dev>
In-Reply-To: <550592@nixpkgs.nixlore.dev>
References: <550592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550592#issuecomment-5228398425
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, if your concern is being able to exclude Darwin from valid platforms, that's what `meta.badPlatforms` is for, or you can just redefine `meta.platforms` per derivation and it'll get merged correctly.
