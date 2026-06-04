From: "Bahaaio" <Bahaaio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/yazi: YAZI_CONFIG_HOME is always set even if config is empty
Date: Thu, 04 Jun 2026 01:08:58 +0000
Message-ID: <527768.c4618067044@nixpkgs.nixlore.dev>
In-Reply-To: <527768@nixpkgs.nixlore.dev>
References: <527768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527768#issuecomment-4618067044
X-GitHub-Login: Bahaaio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it installs yazi and it's optional dependencies (like resvg, and poppler-utils) and I don't have to worry about it.

One more thing is that the package itself seems to support this but it doesn't work.

https://github.com/NixOS/nixpkgs/blob/b3da656039dc7a6240f27b2ef8cc6a3ef3bccae7/pkgs/by-name/ya/yazi/package.nix#L57-L59
