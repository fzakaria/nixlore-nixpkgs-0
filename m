From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim: wrapper.nix doesn't check `share/applications` folder before handling
Date: Tue, 21 Apr 2026 13:59:22 +0000
Message-ID: <512052.c4289122435@nixpkgs.nixlore.dev>
In-Reply-To: <512052@nixpkgs.nixlore.dev>
References: <512052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512052#issuecomment-4289122435
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you pass an arbitrary derivation ofc the wrapper can break. Work around that. We still dont know the root intention behind removing that folder.
