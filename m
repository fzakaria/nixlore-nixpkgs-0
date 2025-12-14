From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] treewide: remove all-packages.nix overrides of packages defined in by-name (H)
Date: Sun, 14 Dec 2025 21:24:54 +0000
Message-ID: <469776.c3652166225@nixpkgs.nixlore.dev>
In-Reply-To: <469776@nixpkgs.nixlore.dev>
References: <469776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469776#issuecomment-3652166225
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe for hyprland it works, but even then it's referenced both inside the argset and outside, which means we still have to change it in multiple places.

For the rest of the packages it's just an indirection, with the same number of lines to be changed.
