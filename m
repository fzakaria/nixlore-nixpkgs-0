From: "saadndm" <saadndm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.canola-nvim: init at 0.1.0-1
Date: Sun, 19 Jul 2026 07:09:46 +0000
Message-ID: <537646.c5014813712@nixpkgs.nixlore.dev>
In-Reply-To: <537646@nixpkgs.nixlore.dev>
References: <537646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537646#issuecomment-5014813712
X-GitHub-Login: saadndm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the guidance. I had some trouble with `luarocks-packages-updater` because I was on Determinate Nix and it polluted stderr with some warnings, breaking the updater's `stderr` parsing. But I got it working by running in a temporary clean Nix configuration
