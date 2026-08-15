From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stackblaster: init
Date: Sat, 15 Aug 2026 03:00:24 +0000
Message-ID: <552853.rc3788324316@nixpkgs.nixlore.dev>
In-Reply-To: <552853.patch.9c01702d050e@nixpkgs.nixlore.dev>
References: <552853@nixpkgs.nixlore.dev> <552853.patch.9c01702d050e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552853#discussion_r3788324316
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stackblaster/package.nix b/pkgs/by-name/st/stackblaster/package.nix

```suggestion
buildGoModule (finalAttrs: {
```
This is a convention that will ease future maintenance (so you can reference the final attributes from within this set itself).
