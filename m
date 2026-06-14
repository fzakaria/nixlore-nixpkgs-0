From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: 318 -> 319
Date: Sun, 14 Jun 2026 18:29:18 +0000
Message-ID: <531163.rc3410020842@nixpkgs.nixlore.dev>
In-Reply-To: <531163.patch.ac7b44060886@nixpkgs.nixlore.dev>
References: <531163@nixpkgs.nixlore.dev> <531163.patch.ac7b44060886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531163#discussion_r3410020842
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix

```suggestion
      --replace-fail "from androguard.core.bytecodes import apk" "from androguard.core import apk" \
      --replace-fail "-k" "--keep-broken-res" \
      --replace-fail "-m" "--match-original"
```

Fix for apktool v3.
