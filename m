From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: remove all-packages.nix overrides of packages defined in by-name (H)
Date: Sat, 13 Dec 2025 17:20:19 +0000
Message-ID: <469776.c3649636466@nixpkgs.nixlore.dev>
In-Reply-To: <469776@nixpkgs.nixlore.dev>
References: <469776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469776#issuecomment-3649636466
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff LGTM, but I also agree with @fufexan comment, so what's the good compromise here?

Obviously, it's nice to not redundantly declare an override for something that doesn't override. But, hyprland packages are usually ahead of our defaults frequently and can respect the maintainer's desires to keep it simpler to maintain.
