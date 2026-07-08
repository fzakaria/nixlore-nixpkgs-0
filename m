From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Wed, 08 Jul 2026 01:49:38 +0000
Message-ID: <538524.c4910641560@nixpkgs.nixlore.dev>
In-Reply-To: <538524@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#issuecomment-4910641560
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538524 --pkgs=pkgsCross.aarch64-multiplatform --package python314Packages.oauth-cli-kit --package python314Packages.slackify-markdown --package python313Packages.dingtalk-stream --package nanobot --package python314Packages.dingtalk-stream --package python313Packages.qq-botpy --package python313Packages.slackify-markdown --package python314Packages.qq-botpy --package python313Packages.oauth-cli-kit`
Commit: `373dccf33aab231deb4db5eec856ac12b9761842`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pkgsCross.aarch64-multiplatform.nanobot

  :white_check_mark: 8 packages built:

- pkgsCross.aarch64-multiplatform.python313Packages.dingtalk-stream
- pkgsCross.aarch64-multiplatform.python313Packages.oauth-cli-kit
- pkgsCross.aarch64-multiplatform.python313Packages.qq-botpy
- pkgsCross.aarch64-multiplatform.python313Packages.slackify-markdown
- pkgsCross.aarch64-multiplatform.python314Packages.dingtalk-stream
- pkgsCross.aarch64-multiplatform.python314Packages.oauth-cli-kit
- pkgsCross.aarch64-multiplatform.python314Packages.qq-botpy
- pkgsCross.aarch64-multiplatform.python314Packages.slackify-markdown

But the nanobot not cross-compiling is not your fault; it is python3.13-SSE-Starlette/OpenBLAS that fails to build.
