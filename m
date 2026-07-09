From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] xdg-desktop-portal-cosmic: migrate from make to just
Date: Thu, 09 Jul 2026 10:35:09 +0000
Message-ID: <539922.c4924131307@nixpkgs.nixlore.dev>
In-Reply-To: <539922@nixpkgs.nixlore.dev>
References: <539922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539922#issuecomment-4924131307
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539922 --extra-nixpkgs-config '{ allowBroken = true; allowUnfree = true; }' --additional-package nixosTests.cosmic-noxwayland --additional-package nixosTests.cosmic --additional-package nixosTests.cosmic-autologin --additional-package nixosTests.cosmic-autologin-noxwayland`
Commit: `4c7b9f120adb274c478c1f46b4b3c3a520559057`

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- nixosTests.cosmic
- nixosTests.cosmic-autologin
- nixosTests.cosmic-autologin-noxwayland
- nixosTests.cosmic-noxwayland
- xdg-desktop-portal-cosmic
