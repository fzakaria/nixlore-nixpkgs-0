From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commons-lang: 3.20.0 -> 3.22.0
Date: Sat, 21 Nov 2026 05:17:45 +0000
Message-ID: <570334.r6003047324@nixpkgs.nixlore.dev>
In-Reply-To: <570334@nixpkgs.nixlore.dev>
References: <570334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570334#pullrequestreview-6003047324
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Checked the following:

- Commit message follows the rules.
- License still matches the upstream license.
- The package builds.
  ```shell
  nix-build -A commons-lang https://github.com/r-ryantm/nixpkgs/archive/b92215d0aa0e7af12f9706a508be55f55a1c486b.tar.gz
  ```
- Import check:
  - ```shell
    nix-shell -I nixpkgs=https://github.com/r-ryantm/nixpkgs/archive/b92215d0aa0e7af12f9706a508be55f55a1c486b.tar.gz -p jdk commons-lang
    ```
  - Launch `jshell`
  - Run: `import org.apache.commons.lang3.*;`

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
