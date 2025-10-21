From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.keyoxide: migrate from nodePackages
Date: Tue, 21 Oct 2025 19:33:44 +0000
Message-ID: <453924.rc2449496298@nixpkgs.nixlore.dev>
In-Reply-To: <453924.rc2445728996@nixpkgs.nixlore.dev>
References: <453924@nixpkgs.nixlore.dev> <453924.rc2445728996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453924#discussion_r2449496298
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix

I manually ran `nix-instantiate -A nodePackages` (after removing all aliases that old evaluate anymore) before and after this change. The only difference was
```diff
< /nix/store/5p75sccvdq01crxh9nliwbi31b8x34n5-keyoxide-0.4.4.drv
---
> /nix/store/dl61qx6gm7c9x0c3lg9gik2ssk9kvf2r-keyoxide-cli-0.4.4.drv
```
so it looks good to me.
