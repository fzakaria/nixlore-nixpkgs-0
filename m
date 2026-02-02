From: "filipencopav" <filipencopav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: onnxruntime: can't link "onnxruntime_providers_dnnl" from flake devShell
Date: Mon, 02 Feb 2026 21:20:45 +0000
Message-ID: <485984.c3837476328@nixpkgs.nixlore.dev>
In-Reply-To: <485984@nixpkgs.nixlore.dev>
References: <485984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485984#issuecomment-3837476328
X-GitHub-Login: filipencopav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a package `oneDNN_3_0_1` locally that matches the package used by upstream onnxruntime. I have added some options to the onnxruntime `package.nix` and it successfully built, making a derivation with `libonxruntime_providers_dnnl.so` in `$out/lib`. Yay! I'll create a PR. Is that ok? @puffnfresh @ck3d
