From: "spk" <spk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] phpExtensions.gnupg: 1.5.1 -> 1.5.4
Date: Tue, 04 Nov 2025 08:55:06 +0000
Message-ID: <440364.r3414860924@nixpkgs.nixlore.dev>
In-Reply-To: <440364@nixpkgs.nixlore.dev>
References: <440364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440364#pullrequestreview-3414860924
X-GitHub-Login: spk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested this PR and can confirm it fixes the php-gnupg build failures on nixos-25.05.

  **Tested configurations:**
  - PHP 8.3.27 with php-gnupg 1.5.4
  - PHP 8.4.12 with php-gnupg 1.5.4

  **Previous error (with php-gnupg 1.5.1):**
  error: builder for '/nix/store/...-php-gnupg-1.5.1.drv' failed with exit code 2
  Tests failed (2/34):
  - sign a text with sigmode SIG_MODE_CLEAR [tests/gnupg_oo_sign_clear.phpt]
  - sign a text with sigmode SIG_MODE_CLEAR [tests/gnupg_res_sign_clear.phpt]

All tests now pass with the updated version.

Reviewed-by: spk <spk@users.noreply.github.com>
