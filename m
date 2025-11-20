From: "sabisho" <sabisho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkvtoolnix: opening file chooser leads to crash
Date: Thu, 20 Nov 2025 02:28:33 +0000
Message-ID: <463016.c3555496358@nixpkgs.nixlore.dev>
In-Reply-To: <463016@nixpkgs.nixlore.dev>
References: <463016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463016#issuecomment-3555496358
X-GitHub-Login: sabisho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this. Running MKVToolnix via `nix-shell -p mkvtoolnix` does make it crash when opening the file chooser.
I had to install it the declarative way by adding into my system pkgs.
