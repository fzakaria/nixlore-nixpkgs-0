From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: build failures
Date: Sat, 22 Nov 2025 21:04:04 +0000
Message-ID: <461605.c3567047971@nixpkgs.nixlore.dev>
In-Reply-To: <461605@nixpkgs.nixlore.dev>
References: <461605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3567047971
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [@spiage](https://github.com/spiage) Bit of a shot in the dark, but does the config build when disabling [`nixpkgs.config.cudaSupport`](https://github.com/spiage/nixos-config/blob/ddcf5d3e0fc27acd683a92d675aa4e6798cf15f6/machines%2Fi9.nix#L169)? That could narrow it down. I have no means to test this right now unfortunately.

Done. The new configuration is /nix/store/j2lcd2mn9rns8rf4nxg5wk9q9llkgnzx-nixos-system-i9-25.11.20251122.050e09e

but ollama's response without nixpkgs.config.cudaSupport = true is too slow
I think I need to open a new issue about python3.13-rapidocr-onnxruntime build failure

Thank you!
