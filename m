From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.show-in-file-manager: 1.1.6 -> 1.1.8
Date: Sun, 06 Dec 2026 22:31:23 +0000
Message-ID: <597328.r6213612291@nixpkgs.nixlore.dev>
In-Reply-To: <597328@nixpkgs.nixlore.dev>
References: <597328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597328#pullrequestreview-6213612291
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Checked the following:

- Commit message follows the rules.
- Changelog:
  - `1.1.7`: https://github.com/damonlynch/showinfilemanager/releases/tag/v1.1.7
  - `1.1.8`: https://github.com/damonlynch/showinfilemanager/releases/tag/v1.1.8
- License still matches the upstream license.
- The package builds on `x86_64-linux`.
  ```shell
  nix-build -A python3Packages.show-in-file-manager https://github.com/r-ryantm/nixpkgs/archive/f2a3222d95685f33c04fa6b20329e9e262f86149.tar.gz
  ```
- The library works:
  - Created a shell with `python3Packages.show-in-file-manager`:
    ```nix
    pkgs.python3.withPackages(ps: [ ps.show-in-file-manager ])
    ```
  - Test library:
    https://github.com/user-attachments/assets/43b02de1-7289-4b7d-8634-22f623862c51

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
