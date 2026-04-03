From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skorch: enable python 3.13
Date: Fri, 03 Apr 2026 15:13:01 +0000
Message-ID: <506321.c4183890384@nixpkgs.nixlore.dev>
In-Reply-To: <506321@nixpkgs.nixlore.dev>
References: <506321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506321#issuecomment-4183890384
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For stable version, adding a patch seems to work, at least it unblocks the skorch build for python 3.13 
```
          (prev.fetchpatch {
            url = "https://patch-diff.githubusercontent.com/raw/skorch-dev/skorch/pull/1082.patch";
            hash = "sha256-ThsvbTrBruuRNUlay03mnzmknHgcTF9gA6M9JTgM8/w=";
          })
```

cc @GaetanLepage
