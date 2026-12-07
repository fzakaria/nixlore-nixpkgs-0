From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherrytree: 1.7.3 -> 1.7.4
Date: Mon, 07 Dec 2026 21:29:54 +0000
Message-ID: <596339.r6229957550@nixpkgs.nixlore.dev>
In-Reply-To: <596339@nixpkgs.nixlore.dev>
References: <596339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596339#pullrequestreview-6229957550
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
  ```bash
  nix-build -A cherrytree https://github.com/r-ryantm/nixpkgs/archive/8cd80ee32877daaf7edf550631c3e5c3acaab1c4.tar.gz
  ````
- The binary runs.
  ```bash
  ./result/bin/cherrytree
  ```
  https://github.com/user-attachments/assets/210063d8-66ca-4f5f-92fb-3f5f8e425882

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
