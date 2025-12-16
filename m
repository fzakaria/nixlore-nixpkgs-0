From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r2modman: 3.2.10 -> 3.2.11
Date: Tue, 16 Dec 2025 21:46:38 +0000
Message-ID: <468782.rc2624852797@nixpkgs.nixlore.dev>
In-Reply-To: <468782.rc2624793810@nixpkgs.nixlore.dev>
References: <468782@nixpkgs.nixlore.dev> <468782.rc2624793810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468782#discussion_r2624852797
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/r2/r2modman/package.nix b/pkgs/by-name/r2/r2modman/package.nix

`Fetchpatch` doesn't seem to work for me?

```nix
   (fetchpatch {
      url = "https://github.com/ebkr/r2modmanPlus/commit/24a2b8386c7fe9a6856cea06967c96aa685d3660.patch?full_index=1";
      hash = lib.fakeHash;
    })
```

Log:
```sh
error: Normalized patch '/build/patch' is empty (while the fetched file was not)!
Did you maybe fetch a HTML representation of a patch instead of a raw patch?
```

Other packages did the exact same and seem to get away with this...
