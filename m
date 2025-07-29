From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/syncthing: module overwrites settings
Date: Tue, 29 Jul 2025 00:40:57 +0000
Message-ID: <428808.c3130214447@nixpkgs.nixlore.dev>
In-Reply-To: <428808@nixpkgs.nixlore.dev>
References: <428808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/428808#issuecomment-3130214447
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is the issue here specific to the gui settings, or does it apply to all config "sub options"?

I don't immediately see an issue with changing this from a `PUT` to a `PATCH`, but perhaps it should be an option (a la `users.mutableUsers`).
