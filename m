From: "WiredMic" <WiredMic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spellchecker-cli: init at 7.0.3
Date: Mon, 29 Jun 2026 10:55:37 +0000
Message-ID: <522048.c4831673967@nixpkgs.nixlore.dev>
In-Reply-To: <522048@nixpkgs.nixlore.dev>
References: <522048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522048#issuecomment-4831673967
X-GitHub-Login: WiredMic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a [passthru.updateScript](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates) and tested it with
```shell
nix-update spellchecker-cli --use-update-script
```
I thought that [r-ryantm](https://github.com/r-ryantm) could update it without because it is packaged from GitHub.
