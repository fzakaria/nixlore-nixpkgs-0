From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socket_wrapper: 1.5.2 -> 1.5.3
Date: Mon, 30 Nov 2026 09:32:08 +0000
Message-ID: <594411.r6109695610@nixpkgs.nixlore.dev>
In-Reply-To: <594411@nixpkgs.nixlore.dev>
References: <594411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594411#pullrequestreview-6109695610
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Checked the following:

- Commit message follows the rules.
- [Changelog](https://git.samba.org/?p=socket_wrapper.git;a=blob;f=CHANGELOG.md;h=d80a2f50bdfefaae38f56cf004165266eb51d3b1;hb=HEAD).
- License still matches the upstream license.
- The package builds.
  ```shell
  nix-build -A socket_wrapper https://github.com/r-ryantm/nixpkgs/archive/288e0f614696a259c96c580000a064d54afdf9d9.tar.gz
  ```
- The library works.

https://github.com/user-attachments/assets/fe69bab2-56f2-4f32-af8a-0271b0493bcb

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
