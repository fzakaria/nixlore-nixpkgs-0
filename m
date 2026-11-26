From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-age: 1.5.0 -> 1.6.1
Date: Thu, 26 Nov 2026 10:09:38 +0000
Message-ID: <593375.r6072140596@nixpkgs.nixlore.dev>
In-Reply-To: <593375@nixpkgs.nixlore.dev>
References: <593375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593375#pullrequestreview-6072140596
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
  nix-build -A paper-age https://github.com/r-ryantm/nixpkgs/archive/03c9b5685493fe41eff8d20c7d46436c3e52433c.tar.gz
  ```
- The binary runs.
  ```shell
  ./result/bin/paper-age
  ```
Result:

https://github.com/user-attachments/assets/6434143d-3b8f-48bd-a9d8-df8ddecfe151

https://github.com/user-attachments/assets/4f68b9f5-6dfe-4411-8e09-99a0c2906500

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
