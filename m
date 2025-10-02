From: "mksafavi" <mksafavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wasm-bindgen-cli_0_2_104: init at 0.2.104
Date: Thu, 02 Oct 2025 18:16:30 +0000
Message-ID: <443183.c3362428393@nixpkgs.nixlore.dev>
In-Reply-To: <443183@nixpkgs.nixlore.dev>
References: <443183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443183#issuecomment-3362428393
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this line needs to be updated:
[  wasm-bindgen-cli = wasm-bindgen-cli_0_2_100;](https://github.com/NixOS/nixpkgs/blob/2a7c84e1e740f004e0fe5c2577a63d1e659a496c/pkgs/top-level/aliases.nix#L2661)


Also the docs link is not valid anymore:
```
homepage = "https://rustwasm.github.io/docs/wasm-bindgen/";
#to:
homepage = "wasm-bindgen.github.io/wasm-bindgen/";
```
