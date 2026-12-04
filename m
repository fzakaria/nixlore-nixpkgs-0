From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moonlight-qt: capture system shortcuts on darwin
Date: Fri, 04 Dec 2026 22:23:20 +0000
Message-ID: <596626.c7425876945@nixpkgs.nixlore.dev>
In-Reply-To: <596626@nixpkgs.nixlore.dev>
References: <596626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596626#issuecomment-7425876945
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix repl -f default.nix --system aarch64-darwin
nix-repl> (builtins.elemAt (builtins.elemAt moonlight-qt.buildInputs 0).buildInputs 0).NIX_CFLAGS_COMPILE
"-DSDL_MAC_NO_SANDBOX=1"
```
