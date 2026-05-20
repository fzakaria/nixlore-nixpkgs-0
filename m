From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: krita: dealing with PyQt6 6.11
Date: Wed, 20 May 2026 10:17:39 +0000
Message-ID: <522183.c4497298731@nixpkgs.nixlore.dev>
In-Reply-To: <522183@nixpkgs.nixlore.dev>
References: <522183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/522183#issuecomment-4497298731
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. I've read the context of that commit archlinux is patching, it's to solve pyqt5/pyqt6 conflict, which won't be issue for nix so we don't need it
2. I can confirm just patching `set(abi_version "13.0")` -> `set(abi_version "13.8")` on staging-next builds a krita that's working for me. Would you like to create a PR for that?
3. Not sure why krita is crashing on your machine, I would guess maybe you have some corrupted krita config in your home folder but it's hard to tell without seeing krita log
