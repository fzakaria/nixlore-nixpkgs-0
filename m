From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengrok: 1.14.17 -> 1.14.21
Date: Wed, 18 Nov 2026 04:07:18 +0000
Message-ID: <561332.r5950659753@nixpkgs.nixlore.dev>
In-Reply-To: <561332@nixpkgs.nixlore.dev>
References: <561332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561332#pullrequestreview-5950659753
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
  nix-build -A opengrok https://github.com/r-ryantm/nixpkgs/archive/d5c90763c3bf12ba1fcda3791be53a5a0d6aa08a.tar.gz
  ```
- The binary runs.
  ```shell
  ./result/bin/opengrok --version
  ```
https://github.com/user-attachments/assets/522e1878-45e7-4ff1-9f04-c78011511891

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
