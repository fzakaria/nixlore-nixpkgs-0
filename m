From: "ynty" <ynty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-with-extensions: Application Bundle for macOS is x64-only even on aarch64-darwin (Apple Silicon Mac)
Date: Fri, 06 Feb 2026 15:50:05 +0000
Message-ID: <487538.c3861156717@nixpkgs.nixlore.dev>
In-Reply-To: <487538@nixpkgs.nixlore.dev>
References: <487538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/487538#issuecomment-3861156717
X-GitHub-Login: ynty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then, `sudo darwin-rebuild switch --flake <flake-path> --option substituters "https://mirror.sjtu.edu.cn/nix-channels/store"`.

I tried to remove `--option substituters "https://mirror.sjtu.edu.cn/nix-channels/store"` to use official cache.nixos.org, it can still reproduce the problem.
