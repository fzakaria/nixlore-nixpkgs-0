From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Wed, 18 Nov 2026 22:42:39 +0000
Message-ID: <551532.rc4621872446@nixpkgs.nixlore.dev>
In-Reply-To: <551532.patch.a9e503de5d28@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev> <551532.patch.a9e503de5d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#discussion_r4621872446
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-vpn-api-core/default.nix b/pkgs/development/python-modules/proton-vpn-api-core/default.nix

```suggestion
      --replace-fail \
        'program=$PWD/target/debug/nm-protun-service' \
        'program=$out/libexec/nm-protun-service'
```

Cosmetic suggestion (same elsewhere)
