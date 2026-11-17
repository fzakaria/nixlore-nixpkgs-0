From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nuitka: 4.2.2 -> 4.4
Date: Tue, 17 Nov 2026 05:08:58 +0000
Message-ID: <587705.r5933242586@nixpkgs.nixlore.dev>
In-Reply-To: <587705@nixpkgs.nixlore.dev>
References: <587705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587705#pullrequestreview-5933242586
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

### Requested Change

License does not match the upstream license.

- The Nixpkgs derivation uses `lib.licenses.asl20`.
- Upstream changed their license to AGPLv3.
  - [License File](https://github.com/Nuitka/Nuitka/blob/main/LICENSE.txt) in Upstream Repo
  - [License File](https://github.com/Nuitka/Nuitka/blob/938d53ad236e8e3734b5c41a0d2f4753b665a377/LICENSE.txt) in Upstream Repo (Permalink)

### LGTM

Checked the following:

- Commit message follows the rules.
- Upstream doesn't have a changelog for patch versions.
- The package builds.
  ```shell
  nix-build -A python3Packages.nuitka https://github.com/r-ryantm/nixpkgs/archive/dbbb167c661549c7b8417d38405765c33d6eb9b2.tar.gz
  ```
- The binary runs.
  ```shell
  ./result/bin/nuitka --version
  ./result/bin/nuitka --help
  ```
