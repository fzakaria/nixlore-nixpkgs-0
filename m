From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] various: move qt6 applications to by-name, part 2
Date: Mon, 02 Feb 2026 17:49:10 +0000
Message-ID: <485734.rc2755553480@nixpkgs.nixlore.dev>
In-Reply-To: <485734.patch.f0450cc21f9c@nixpkgs.nixlore.dev>
References: <485734@nixpkgs.nixlore.dev> <485734.patch.f0450cc21f9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485734#discussion_r2755553480
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

```nix
  qmasterpassword-wayland = qmasterpassword.override {
```
otherwise you lose the `override` interface. Or was that fixed?
