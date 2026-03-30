From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installFonts: error about woff files being present
Date: Mon, 30 Mar 2026 18:38:37 +0000
Message-ID: <504978.r4032390318@nixpkgs.nixlore.dev>
In-Reply-To: <504978@nixpkgs.nixlore.dev>
References: <504978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504978#pullrequestreview-4032390318
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This bash is not syntactically correct, the following error occurs when removing the webfont output from `fira-go` to trigger the warning:

```
building '/nix/store/3ridgbszh96h9q7sfrlpk8a4q0x20bvg-fira-go-1.001.drv'...
/nix/store/3aliy5d1pgrrmkyv8dj7ydy2ad5k6ar0-install-fonts-hook/nix-support/setup-hook: line 67: warning: here-document at line 50 delimited by end-of-file (wanted `EOF')
/nix/store/3aliy5d1pgrrmkyv8dj7ydy2ad5k6ar0-install-fonts-hook/nix-support/setup-hook: line 68: syntax error: unexpected end of file from `if' command on line 46
```
Please make sure to test your work thoroughly
