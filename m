From: "pikeas" <pikeas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uutils-coreutils: 0.8.0 package size 100x larger
Date: Tue, 07 Apr 2026 18:59:24 +0000
Message-ID: <507675.c4201492860@nixpkgs.nixlore.dev>
In-Reply-To: <507675@nixpkgs.nixlore.dev>
References: <507675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507675#issuecomment-4201492860
X-GitHub-Login: pikeas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ls -li $(nix eval --raw nixpkgs#uutils-coreutils-noprefix)/bin/ | head -5
total 1503360
4632118 -r-xr-xr-x 1 root root 14253632 Jan  1  1970 [
4632169 -r-xr-xr-x 1 root root 14253632 Jan  1  1970 arch
4632195 -r-xr-xr-x 1 root root 14253632 Jan  1  1970 b2sum
4632271 -r-xr-xr-x 1 root root 14253632 Jan  1  1970 base32
```

The inodes are different.
