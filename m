From: "hilorioze" <hilorioze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux_zen: installs vmlinuz instead of bzImage on x86_64-linux
Date: Mon, 29 Jun 2026 10:54:03 +0000
Message-ID: <535850.c4831662116@nixpkgs.nixlore.dev>
In-Reply-To: <535850@nixpkgs.nixlore.dev>
References: <535850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535850#issuecomment-4831662116
X-GitHub-Login: hilorioze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems that https://github.com/NixOS/nixpkgs/pull/536173 fixed it according to the successful build and the kernel store path: https://github.com/hilorioze/nixos-dotfiles/actions/runs/28356395741/job/84001012284
```
❯ , tree $(nix build --no-link --print-out-paths nixpkgs#linux_zen)
Finished at 11:53:37 after 0s
/nix/store/xkz187rxlymy1y2923i8jddnapybh2bp-linux-zen-7.1.2
├── bzImage
└── System.map
```
