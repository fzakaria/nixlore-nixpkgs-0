From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.12.0 -> 1.12.3
Date: Tue, 01 Dec 2026 07:16:23 +0000
Message-ID: <595806.r6126679802@nixpkgs.nixlore.dev>
In-Reply-To: <595806@nixpkgs.nixlore.dev>
References: <595806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595806#pullrequestreview-6126679802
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
  nix-build -A hedgedoc https://github.com/NixOS/nixpkgs/archive/8c10034f4b4a28f5b386e654b167ccfa2922c64e.tar.gz
  ```
- The binary works.

https://github.com/user-attachments/assets/eb95baa9-8cee-4900-a32e-8b41922a29d0

https://github.com/user-attachments/assets/6019628f-7d62-458e-931b-1d7ba116386e

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
