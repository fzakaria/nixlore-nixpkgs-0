From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pax-utils: 1.3.8 -> 1.3.10
Date: Mon, 29 Dec 2025 22:47:41 +0000
Message-ID: <464821.c3697697035@nixpkgs.nixlore.dev>
In-Reply-To: <464821@nixpkgs.nixlore.dev>
References: <464821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464821#issuecomment-3697697035
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`aarch64-darwin` was failing for a while on hydra as well: https://hydra.nixos.org/build/314413362 . `pax-utils-1.3.7` was a last working version. I'll try to sprinkle `-Duse_seccomp=false` to see if we can get `macos` back.
