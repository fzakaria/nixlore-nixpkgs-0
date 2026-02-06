From: "SaltedFishesNG" <SaltedFishesNG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 00:43:16 +0000
Message-ID: <477048.c3857159639@nixpkgs.nixlore.dev>
In-Reply-To: <477048@nixpkgs.nixlore.dev>
References: <477048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477048#issuecomment-3857159639
X-GitHub-Login: SaltedFishesNG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, will this work with just `systemdLibs` or do we need all of systemd?

cryptsetup uses only the following libraries located in the `pkgs.systemd/lib/cryptsetup/` directory:
`libcryptsetup-token-systemd-fido2.so`
`libcryptsetup-token-systemd-pkcs11.so`
`libcryptsetup-token-systemd-tpm2.so`
However, these libraries require the use of systemd that includes cryptsetup.
