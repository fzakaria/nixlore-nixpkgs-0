From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] curl, curlFull, curlWithGnuTls: move to pkgs/by-name; curlFull: include c-ares support
Date: Fri, 07 Aug 2026 21:35:44 +0000
Message-ID: <550289.c5222238029@nixpkgs.nixlore.dev>
In-Reply-To: <550289@nixpkgs.nixlore.dev>
References: <550289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550289#issuecomment-5222238029
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not explicitly that I know of, @SandaruKasa, yet [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/tree/master/pkgs#package-naming) states that the `pname` _"must not contain uppercase letters"_; and there are more `*-full` and `*Full` packages in `all-packages.nix`:

```
··» grep -c -- -full pkgs/top-level/all-packages.nix
48
··» grep -c -- Full pkgs/top-level/all-packages.nix
25
```
