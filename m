From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spell-cli: init at 0-unstable-2026-05-17
Date: Mon, 18 May 2026 20:12:08 +0000
Message-ID: <521276.c4481658426@nixpkgs.nixlore.dev>
In-Reply-To: <521276@nixpkgs.nixlore.dev>
References: <521276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521276#issuecomment-4481658426
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, thanks for making it build from source ^^

Though right now the build fails for me;

```
error: hash mismatch in fixed-output derivation '/nix/store/k2bvajsswjzgd3di0nzyrhgy7qc0w3qz-freetype2-1518bc8.drv':
         specified: sha256-rOuEzP5R2vtyVYFjSUBD+Z6ALeznKBbOaz2YbjfWnmg=
            got:    sha256-BUUNYa/GclctK6INxYxxDK11yx2RPVekngi5T0IRZ9k=
```

I assume you have some stale paths in your nix store making it succeed when it shouldn't?
