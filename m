From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jwasm: 2.20 -> 2.21
Date: Sat, 14 Nov 2026 10:42:35 +0000
Message-ID: <584823.r5903895923@nixpkgs.nixlore.dev>
In-Reply-To: <584823@nixpkgs.nixlore.dev>
References: <584823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584823#pullrequestreview-5903895923
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

### Requested Change

License does not match the upstream license.

- The Nixpkgs derivation uses `lib.licenses.gpl2Plus`.
- Upstream is licensed under the Sybase Open Watcom Public License.
  - [License File](https://github.com/Baron-von-Riedesel/JWasm/blob/master/Html/License.html) in Upstream Repo
  - [License File](https://github.com/Baron-von-Riedesel/JWasm/blob/77ccfcd8bd8da810b1e6edb4ce9a1919c9172c6a/Html/License.html) in Upstream Repo (Permalink)

### LGTM

Checked the following:

- Commit message follows the rules.
- The upstream changes are checked (changelog or compare link).
- The package builds.
  ```shell
  nix build github:r-ryantm/nixpkgs/9e979f123313778580557f78e45396f13d83d139#jwasm
  ```
- The binary runs.
  ```shell
  ./result/bin/jwasm --version
  ./result/bin/jwasm --help
  ```
