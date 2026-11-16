From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reviewdog: 0.21.2 -> 0.21.3
Date: Mon, 16 Nov 2026 20:00:02 +0000
Message-ID: <584502.r5926621607@nixpkgs.nixlore.dev>
In-Reply-To: <584502@nixpkgs.nixlore.dev>
References: <584502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584502#pullrequestreview-5926621607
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
  nix-build -A reviewdog https://github.com/r-ryantm/nixpkgs/archive/89058554e280f1c1d1df328b9910c42c9041aca6.tar.gz
  ```
- The binary runs.
  ```shell
  ./result/bin/reviewdog --help
  ```
https://github.com/user-attachments/assets/1422ca2f-26e2-4045-aac2-3377ae29b10b

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
