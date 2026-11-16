From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Out-of-Bounds Write in Google Brotli Decoder
Date: Mon, 16 Nov 2026 21:53:20 +0000
Message-ID: <577796.c6930510997@nixpkgs.nixlore.dev>
In-Reply-To: <577796@nixpkgs.nixlore.dev>
References: <577796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/577796#issuecomment-6930510997
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem completed. We have a lot of packages that vendor brotli :( 

e.g. https://github.com/NixOS/nixpkgs/blob/nixos-26.05/pkgs/by-name/bu/bun/package.nix#L121 is vulnerable still
