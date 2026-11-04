From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatgpt: package primary runtime
Date: Wed, 04 Nov 2026 22:26:15 +0000
Message-ID: <581299.rc4474123712@nixpkgs.nixlore.dev>
In-Reply-To: <581299.patch.7fd479cae2bb@nixpkgs.nixlore.dev>
References: <581299@nixpkgs.nixlore.dev> <581299.patch.7fd479cae2bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581299#discussion_r4474123712
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chatgpt/package.nix b/pkgs/by-name/ch/chatgpt/package.nix

Sorry for the delay.

Maybe something like

```suggestion
  codex,
  # overriding to true greatly reduces the closure size,
  # but requires nix-ld on NixOS.
  skip-primary-runtime ? false,
```
would be a good idea?
