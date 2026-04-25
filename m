From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/systemd-boot: systemd stage 1 does not support Yubikeys yet
Date: Sat, 25 Apr 2026 20:41:09 +0000
Message-ID: <513332.c4320512556@nixpkgs.nixlore.dev>
In-Reply-To: <513332@nixpkgs.nixlore.dev>
References: <513332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513332#issuecomment-4320512556
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we just need to improve the assertion message. There are no plans to support the old `yubikeySupport` mechanism, so it will be removed in 26.11.

Done in: https://github.com/NixOS/nixpkgs/pull/513462
