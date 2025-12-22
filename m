From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdePackages.kinfocenter: "Failed to register with host portal QDBusError"
Date: Mon, 22 Dec 2025 18:43:55 +0000
Message-ID: <473385.c3683569537@nixpkgs.nixlore.dev>
In-Reply-To: <473385@nixpkgs.nixlore.dev>
References: <473385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/473385#issuecomment-3683569537
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

kinfocenter requires a system service to run, which you can't install with just Nix-on-non-NixOS.
