From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixbox: init at 0.2.0
Date: Wed, 26 Aug 2026 17:32:12 +0000
Message-ID: <556671.rc3865185960@nixpkgs.nixlore.dev>
In-Reply-To: <556671.patch.0cfd4af88a63@nixpkgs.nixlore.dev>
References: <556671@nixpkgs.nixlore.dev> <556671.patch.0cfd4af88a63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556671#discussion_r3865185960
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixbox/package.nix b/pkgs/by-name/ni/nixbox/package.nix

```suggestion
rustPlatform.buildRustPackage (finalAttrs: {
```
We try to use this pattern instead of `rec`.
