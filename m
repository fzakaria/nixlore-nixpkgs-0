From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubiswitch: 0.18 -> 0.19
Date: Sun, 29 Nov 2026 14:36:00 +0000
Message-ID: <592947.c7257428943@nixpkgs.nixlore.dev>
In-Reply-To: <592947@nixpkgs.nixlore.dev>
References: <592947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592947#issuecomment-7257428943
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you for following up on this pull request. How did you re-built and test this app locally on your machine? Which commands did you use?

I ran:
```
nix run nixpkgs#nixpkgs-review -- pr 592947
```

then, 
```
R=~/.cache/nixpkgs-review/pr-592947/results/yubiswitch-aarch64-darwin
codesign --verify --deep --strict $R/Applications/yubiswitch.app && echo "SIGNATURE OK" # it echoed "SIGNATURE OK"
open $R/Applications/yubiswitch.app
```
