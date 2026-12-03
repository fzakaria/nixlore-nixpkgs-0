From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 7.28.0 -> 7.30.0
Date: Thu, 03 Dec 2026 22:23:47 +0000
Message-ID: <586505.r6179660537@nixpkgs.nixlore.dev>
In-Reply-To: <586505@nixpkgs.nixlore.dev>
References: <586505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586505#pullrequestreview-6179660537
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Checked the following:

- Commit message follows the rules.
- The upstream changes are checked (changelog or compare link).
- License still matches the upstream license.
- The package builds on `x86_64-linux`.
  ```shell
  nix-build -A pmd https://github.com/r-ryantm/nixpkgs/archive/2d735a8ecf914f6fe1f7c7e0b6baa4e6e38df95b.tar.gz
  ```
- The binary works.
  https://github.com/user-attachments/assets/facdf558-aaf4-4d70-a152-7f2ef12fbe52

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
