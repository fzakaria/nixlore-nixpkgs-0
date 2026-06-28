From: "tempergate" <tempergate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] far2l: Enable plugins
Date: Sun, 28 Jun 2026 23:46:23 +0000
Message-ID: <536419.rc3488728900@nixpkgs.nixlore.dev>
In-Reply-To: <536419.patch.ba75a043c26d@nixpkgs.nixlore.dev>
References: <536419@nixpkgs.nixlore.dev> <536419.patch.ba75a043c26d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536419#discussion_r3488728900
X-GitHub-Login: tempergate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/far2l/package.nix b/pkgs/by-name/fa/far2l/package.nix
> @@ -53,57 +87,104 @@ stdenv.mkDerivation rec {
>      hash = "sha256-LP+agJrYxjH6vLAg6cJTU4/9jYGF9iaZzxA7hozDKNY=";
>    };

good to have patch that not accepted to master, but builds with no errors on rev = "6c9a96308e60fc0d41574126a222a361659553a2";
```
patches = [

          # Fix sudo helper stealing TTY input in mortal mode #3426
          (prev.fetchpatch {
            url = "https://github.com/elfmz/far2l/commit/d9f96544adf36d93de813f2f918b78a6f37c61e4.patch";
            sha256 = "sha256-hkFunNxey7A47va8Rm0ZOknM0jPuuT9AL5nfXdssE8s=";
          })

];

```
