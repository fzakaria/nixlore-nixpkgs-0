From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsCross.wasi32.buildPackages.rustc: fix build
Date: Fri, 26 Dec 2025 17:37:47 +0000
Message-ID: <463720.rc2648490772@nixpkgs.nixlore.dev>
In-Reply-To: <463720.rc2616914061@nixpkgs.nixlore.dev>
References: <463720@nixpkgs.nixlore.dev> <463720.rc2616914061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463720#discussion_r2648490772
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix

I'm not sure this leaves packaging of wasi rust packages in a working state tbh, but it gets us closer. We still weren't able to package https://github.com/extism/js-pdk after this PR due to [multilib errors](https://github.com/NixOS/nixpkgs/pull/463349#discussion_r2549715899). But that comment I just linked has a non-working example.
