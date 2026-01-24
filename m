From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] local-ai: 2.28.0 -> 4.x
Date: Sat, 24 Jan 2026 23:41:08 +0000
Message-ID: <480216.c3795703425@nixpkgs.nixlore.dev>
In-Reply-To: <480216@nixpkgs.nixlore.dev>
References: <480216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480216#issuecomment-3795703425
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't read every detail yet

---

The server seems to work

But the server seems to be in readonly : when i restart the service, every downloaded backends / models are gone

I don't know yet if it is a package issue or a module issue

---

The module is next to the package

This seems uncommon

```sh
ls -1 ./pkgs/by-name/*/*/module.nix
./pkgs/by-name/lo/local-ai/module.nix
./pkgs/by-name/sa/samsung-unified-linux-driver_1_00_36/module.nix
```

This is probably the reason why it is not listed in the search https://search.nixos.org/options?channel=unstable&query=local-ai

I think the module should be moved to `nixos/modules/services/misc/local-ai.nix`
