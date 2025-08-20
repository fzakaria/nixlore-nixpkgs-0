From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.3.3 -> 6.4.3
Date: Wed, 20 Aug 2025 16:01:42 +0000
Message-ID: <427944.c3206997474@nixpkgs.nixlore.dev>
In-Reply-To: <427944@nixpkgs.nixlore.dev>
References: <427944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427944#issuecomment-3206997474
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Augh, hipblaslt is too large for hydra:

```
$ du (nix build .#rocmPackages.hipblaslt --print-out-paths) -hd0
3.5G    /nix/store/fzibfbxlxvribma5ajd2ywn06kxcyv3a-hipblaslt-6.4.2-unstable-20250422
```
