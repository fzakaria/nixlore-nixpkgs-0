From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/config/i18n: unsupported locales detected: "C"
Date: Sun, 09 Nov 2025 09:45:02 +0000
Message-ID: <458078.c3507846788@nixpkgs.nixlore.dev>
In-Reply-To: <458078@nixpkgs.nixlore.dev>
References: <458078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/458078#issuecomment-3507846788
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK the problem is that the `C` locale is simply always installed, and the NixOS module should filter it out when it aggregates locales to install. A solution is available here:

- https://github.com/NixOS/nixpkgs/pull/460010
