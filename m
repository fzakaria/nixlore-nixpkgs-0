From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] schemacrawler: 18.0.1 -> 18.0.3
Date: Thu, 19 Nov 2026 04:18:46 +0000
Message-ID: <589547.r5969249254@nixpkgs.nixlore.dev>
In-Reply-To: <589547@nixpkgs.nixlore.dev>
References: <589547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589547#pullrequestreview-5969249254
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
- The package builds.
  ```shell
  nix-build -A schemacrawler https://github.com/r-ryantm/nixpkgs/archive/808ff0a29f4e7375364c77a63cff499e27e909b3.tar.gz
  ```
- The binary runs.
  ```shell
  ./result/bin/schemacrawler
  ```
https://github.com/user-attachments/assets/104bd32f-3410-452d-be4d-ad4d8e74e6b2

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
