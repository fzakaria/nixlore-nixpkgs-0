From: "Sittymin" <Sittymin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blender-oneapi: init
Date: Tue, 28 Jul 2026 15:18:53 +0000
Message-ID: <541907.c5106051194@nixpkgs.nixlore.dev>
In-Reply-To: <541907@nixpkgs.nixlore.dev>
References: <541907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541907#issuecomment-5106051194
X-GitHub-Login: Sittymin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should just fix [intel-compute-runtime/package.nix](https://github.com/NixOS/nixpkgs/blob/798224b97cb0470addeddde9f8ba0f1c8f941e5d/pkgs/by-name/in/intel-compute-runtime/package.nix) 🤔

since `nix run` is also looking for `ocloc` - not the `ocloc-<version>` that's actually in there:
```bash
› nix run nixpkgs#intel-compute-runtime
error: unable to execute '/nix/store/q6h13yyzgd1jk01ynbyn591c1896f7bf-intel-compute-runtime-26.22.38646.4/bin/ocloc': No such file or directory
```
