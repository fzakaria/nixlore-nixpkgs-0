From: "ststefa" <ststefa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: d2: libgbm in buildInputs without isLinux guard causes evaluation failure on aarch64-darwin
Date: Sun, 03 May 2026 17:02:36 +0000
Message-ID: <515101.c4366695568@nixpkgs.nixlore.dev>
In-Reply-To: <515101@nixpkgs.nixlore.dev>
References: <515101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515101#issuecomment-4366695568
X-GitHub-Login: ststefa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As you mentioned my comment, I can add that I verified it and it builds properly without any workarounds now.

```sh
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.4.0, macOS 26.4.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.6+1`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/crdl4g58d2blw3m2wlmb5dy765aibvcv-source`
```

Thanks for fixing!
