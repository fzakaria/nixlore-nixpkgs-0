From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature: playwright chromium headless should include `cacerts` and `fontconfig`
Date: Wed, 21 Jan 2026 20:16:41 +0000
Message-ID: <481895.c3780965352@nixpkgs.nixlore.dev>
In-Reply-To: <481895@nixpkgs.nixlore.dev>
References: <481895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481895#issuecomment-3780965352
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah you are correctly right, the https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/web/playwright/chromium.nix

is the `chromium` channel which one should use, but by default `playwright` does not.

Thanks for the help.
