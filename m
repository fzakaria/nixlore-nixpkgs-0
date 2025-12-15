From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/fcitx5: Bug referencing Qt5 package (libsForQt5.fcitx5-with-addons does not exist)
Date: Mon, 15 Dec 2025 04:03:57 +0000
Message-ID: <470817.c3652783795@nixpkgs.nixlore.dev>
In-Reply-To: <470817@nixpkgs.nixlore.dev>
References: <470817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/470817#issuecomment-3652783795
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something is wrong with your nixpkgs input, because this `plasma6Support` option has been removed months ago:
* #417815

That commit 11cb351 is also from over a year ago. Please ensure to use the `nixos-25.11` branch/channel to resolve this issue, as 25.05 is not supported.
