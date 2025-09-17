From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 0.9.0 -> 0.9.9
Date: Wed, 17 Sep 2025 20:17:23 +0000
Message-ID: <443682.c3304439615@nixpkgs.nixlore.dev>
In-Reply-To: <443682@nixpkgs.nixlore.dev>
References: <443682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443682#issuecomment-3304439615
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails to buid for me
```shell
error: hash mismatch in fixed-output derivation '/nix/store/ln54svq5gar4vcc9fsxk4myls72g93rj-opencode-node_modules-0.9.9.drv':
┃            likely URL: (unknown)
┃             specified: sha256-sibjZaPzA4r/CjHg0ual5ueEELDUU1jeZjDnZEMrozI=
┃                   got: sha256-fGf2VldMlxbr9pb3B6zVL+fW1S8bRjefJW+jliTO73A=
┃         expected path: /nix/store/0sykdfx9r9yy2m93rnai65kgr4qmvp30-opencode-node_modules-0.9.9
┃              got path: /nix/store/hx0vw7zzwpr7xs64wv4m7c7d3crqcidr-opencode-node_modules-0.9.9
```
