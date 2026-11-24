From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cjdns: 22.3 -> 22.4
Date: Tue, 24 Nov 2026 21:03:07 +0000
Message-ID: <591537.r6047363317@nixpkgs.nixlore.dev>
In-Reply-To: <591537@nixpkgs.nixlore.dev>
References: <591537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591537#pullrequestreview-6047363317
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
  nix-build -A cjdns https://github.com/r-ryantm/nixpkgs/archive/2885382bb39b3cec71a79bb7b3bcb4d015995669.tar.gz
  ```
- The binary runs.
  ```shell
  ./result/bin/cjdroute
  ```
https://github.com/user-attachments/assets/7c14eaf9-97bd-4261-ac61-889141bc2900

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
