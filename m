From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.3.3 -> 4.4.0
Date: Tue, 03 Feb 2026 14:47:21 +0000
Message-ID: <486487.c3841778138@nixpkgs.nixlore.dev>
In-Reply-To: <486487@nixpkgs.nixlore.dev>
References: <486487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486487#issuecomment-3841778138
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fishMinimal is a real package, granted it's an override of the fish package. We're already overstretched maintaining packages in nixpkgs that I don't see the value in editing bot bumps in this way. It's close enough for me. If you don't want the bot targeting the minimal package, then feel free to open a PR to nixpkgs-update to skip this package. Otherwise, I can't commit to following your suggestion here.
