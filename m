From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan4: Add passthru.saneBackendNames
Date: Wed, 02 Dec 2026 03:22:36 +0000
Message-ID: <596254.rc4764292351@nixpkgs.nixlore.dev>
In-Reply-To: <596254.patch.e91a606c5b65@nixpkgs.nixlore.dev>
References: <596254@nixpkgs.nixlore.dev> <596254.patch.e91a606c5b65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596254#discussion_r4764292351
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/brscan4/package.nix b/pkgs/by-name/br/brscan4/package.nix

Those

```nix
    mkdir -p $out/etc/sane.d
    echo "brother4" > $out/etc/sane.d/dll.conf
```

lines won't be needed anymore since that will be automatically done via `passthru.saneBackendNames`.
