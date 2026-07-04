From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich: 2.7.5 -> 3.0.1
Date: Sat, 04 Jul 2026 16:52:30 +0000
Message-ID: <538371.rc3523537538@nixpkgs.nixlore.dev>
In-Reply-To: <538371.patch.f76955e38608@nixpkgs.nixlore.dev>
References: <538371@nixpkgs.nixlore.dev> <538371.patch.f76955e38608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538371#discussion_r3523537538
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix

```suggestion
    plugin-core = stdenv.mkDerivation {
      pname = "immich-plugin-core";
```
