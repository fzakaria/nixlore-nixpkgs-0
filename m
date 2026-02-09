From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncons: fixed -W option to fix build
Date: Mon, 09 Feb 2026 09:18:03 +0000
Message-ID: <486840.rc2781510082@nixpkgs.nixlore.dev>
In-Reply-To: <486840.patch.5a57de56d203@nixpkgs.nixlore.dev>
References: <486840@nixpkgs.nixlore.dev> <486840.patch.5a57de56d203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486840#discussion_r2781510082
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/js/jsoncons/package.nix b/pkgs/by-name/js/jsoncons/package.nix

```suggestion
  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-error=tautological-overlap-compare";
```
