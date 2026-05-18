From: "afableth" <afableth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worker-build: 0.7.4 -> 0.8.3
Date: Mon, 18 May 2026 23:55:41 +0000
Message-ID: <521579.c4483247371@nixpkgs.nixlore.dev>
In-Reply-To: <521579@nixpkgs.nixlore.dev>
References: <521579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521579#issuecomment-4483247371
X-GitHub-Login: afableth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for checking.
I ran `nixpkgs-review`, but it stoped at this line.
```bash
$ nix-env --extra-experimental-features no-url-literals --option system x86_64-linux -f <nixpkgs> --nix-path nixpkgs=/home/poske57/.cache/nixpkgs-review/pr-521579/nixpkgs nixpkgs-overlays=/tmp/nix-shell-6390-1630036490/tmp18nnyq8a -qaP --xml --out-path --show-trace --no-allow-import-from-derivationZ
```
