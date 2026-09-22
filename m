From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mkl-gnulibs: a variant of mkl linked against GNU OpenMP
Date: Tue, 22 Sep 2026 09:26:26 +0000
Message-ID: <539283.rc4070178167@nixpkgs.nixlore.dev>
In-Reply-To: <539283.patch.9e7451ebb93e@nixpkgs.nixlore.dev>
References: <539283@nixpkgs.nixlore.dev> <539283.patch.9e7451ebb93e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539283#discussion_r4070178167
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkl-gnulibs/package.nix b/pkgs/by-name/mk/mkl-gnulibs/package.nix

```
❯ nix eval .#mkl-gnulibs.meta.platforms
[ "x86_64-linux" "x86_64-darwin" ]
```
I believe this part is linux-specific, so the package should probably only advertise linux in meta
