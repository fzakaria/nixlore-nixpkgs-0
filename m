From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.mkDerivation: faster haddockPhase
Date: Fri, 12 Dec 2025 10:59:20 +0000
Message-ID: <462361.c3646000217@nixpkgs.nixlore.dev>
In-Reply-To: <462361@nixpkgs.nixlore.dev>
References: <462361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462361#issuecomment-3646000217
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before this patch on `41d975f14f0aaeb0e591efb1c817272c20ac4d40`:


```
marc@Mac:~/digitallyinduced/nixpkgs/ > time nix build .#haskellPackages.ihp
nix build .#haskellPackages.ihp  0.55s user 1.08s system 1% cpu 2:39.59 total
```

After this patch on `5b7296475fe2027be0a76dc743b50fc2a299f4f3`:
```
marc@Mac:~/digitallyinduced/nixpkgs/ > time nix build .#haskellPackages.ihp
nix build .#haskellPackages.ihp  0.56s user 1.16s system 1% cpu 2:17.64 total
```
