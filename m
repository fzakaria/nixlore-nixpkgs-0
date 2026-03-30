From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdf-cli: rename from lnreader
Date: Mon, 30 Mar 2026 19:12:25 +0000
Message-ID: <499254.rc3011691814@nixpkgs.nixlore.dev>
In-Reply-To: <499254.patch.8aa691bf3d12@nixpkgs.nixlore.dev>
References: <499254@nixpkgs.nixlore.dev> <499254.patch.8aa691bf3d12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499254#discussion_r3011691814
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix

```suggestion
  lnreader = warnAlias "'lnreader' has been renamed to 'pdf-cli'" pdf-cli; # Added 2026-03-18
```

missing second arg, otherwise e.g. `nix-build -A lnreader` fails `error: expression was expected to be a derivation or collection of derivations, but instead was a function`
