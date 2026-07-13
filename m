From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] llama-cpp: bring back `llama` binary
Date: Mon, 13 Jul 2026 23:03:36 +0000
Message-ID: <541453.c4963639293@nixpkgs.nixlore.dev>
In-Reply-To: <541453@nixpkgs.nixlore.dev>
References: <541453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541453#issuecomment-4963639293
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @jaredmontoya any ideas as to why this is failing? the last PR went thru with no problems :thinking: 

The input `llama-cpp` is removed in the backport, but it is still used in the derivation in NixOS 26.05 [here](https://github.com/NixOS/nixpkgs/blob/569d578509928497eddc3fdbf94a799027050be4/pkgs/by-name/ll/llama-cpp/package.nix#L197).
