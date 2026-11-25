From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jaraco-path: unbreak on darwin
Date: Wed, 25 Nov 2026 19:36:25 +0000
Message-ID: <585954.rc4699925809@nixpkgs.nixlore.dev>
In-Reply-To: <585954.patch.87561edd2f75@nixpkgs.nixlore.dev>
References: <585954@nixpkgs.nixlore.dev> <585954.patch.87561edd2f75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585954#discussion_r4699925809
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jaraco-path/default.nix b/pkgs/development/python-modules/jaraco-path/default.nix

```suggestion
  patches = [
```
would make sure the patch also applies in the future. If we're going through staging anyway, there's no downside to this.
