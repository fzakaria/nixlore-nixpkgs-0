From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv-unwrapped: remove vestigial bs2bSupport flag
Date: Fri, 17 Jul 2026 03:23:06 +0000
Message-ID: <542391.c4998664713@nixpkgs.nixlore.dev>
In-Reply-To: <542391@nixpkgs.nixlore.dev>
References: <542391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542391#issuecomment-4998664713
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~/nixpkgs $ git checkout master
~/nixpkgs $ nix why-depends $(nix-build -A mpv-unwrapped) $(nix-build -A libbs2b)
'/nix/store/4cphsqdqxiygiqaqjkf2fdznv5y7k84w-mpv-0.41.0' does not depend on '/nix/store/gi4ywbrzi8fkcbkr0glcmyjx2dvwqfna-libbs2b-3.1.0'
```

good find!
