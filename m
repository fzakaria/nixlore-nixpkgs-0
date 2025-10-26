From: "haku" <haku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: lutris (mbedtls_2 dependency)
Date: Sun, 26 Oct 2025 10:14:16 +0000
Message-ID: <454995.c3448343318@nixpkgs.nixlore.dev>
In-Reply-To: <454995@nixpkgs.nixlore.dev>
References: <454995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454995#issuecomment-3448343318
X-GitHub-Login: haku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

same error also happens for linphone package in nixos-25.05, which depends: linphone-desktop-5.1.2 --> bctoolbox-5.2.109 --> mbedtls-2.28.10

https://github.com/NixOS/nixpkgs/blob/c8aa8cc00a5cb57fada0851a038d35c08a36a2bb/pkgs/by-name/bc/bctoolbox/package.nix#L6
