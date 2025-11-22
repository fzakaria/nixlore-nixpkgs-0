From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-webui: build failures
Date: Sat, 22 Nov 2025 18:18:26 +0000
Message-ID: <461605.c3566943192@nixpkgs.nixlore.dev>
In-Reply-To: <461605@nixpkgs.nixlore.dev>
References: <461605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461605#issuecomment-3566943192
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@spiage Bit of a shot in the dark, but does the config build when disabling [`nixpkgs.config.cudaSupport`](https://github.com/spiage/nixos-config/blob/ddcf5d3e0fc27acd683a92d675aa4e6798cf15f6/machines%2Fi9.nix#L169)? That could narrow it down. I have no means to test this right now unfortunately.
