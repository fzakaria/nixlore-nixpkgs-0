From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upx: 5.3.0 -> 5.3.1
Date: Wed, 02 Dec 2026 23:10:25 +0000
Message-ID: <595903.r6160686161@nixpkgs.nixlore.dev>
In-Reply-To: <595903@nixpkgs.nixlore.dev>
References: <595903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595903#pullrequestreview-6160686161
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
  ```shell
  nix-build -A upx https://github.com/r-ryantm/nixpkgs/archive/0c2235c59cfff166e6d026998785f80cc168b1a2.tar.gz
  ```
- The binary works.
  https://github.com/user-attachments/assets/d84a61e5-c92f-4275-a3de-6c06671e53df
- I also checked `retdec`, because the `nixpkgs-review` run by @r-ryantm says it failed to build. It is true that it fails to build, but it's not about this PR. I also tried the build on `master` (`4de5f8cf50c671b69b2d60881704b0d8fdd10aa9`) and it fails.
- I also checked `vlang`, because the `nixpkgs-review` run by @yzhou216 says it failed to build. However, it builds successfully for me.

Reviewed-by: ameertaweel <ameertaweel@users.noreply.github.com>
