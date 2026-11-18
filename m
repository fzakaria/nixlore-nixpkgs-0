From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Proton VPN: update Linux and Darwin packages
Date: Wed, 18 Nov 2026 23:19:24 +0000
Message-ID: <551532.rc4622199554@nixpkgs.nixlore.dev>
In-Reply-To: <551532.patch.a9e503de5d28@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev> <551532.patch.a9e503de5d28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532#discussion_r4622199554
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/proton-vpn-api-core/default.nix b/pkgs/development/python-modules/proton-vpn-api-core/default.nix

```suggestion
    tag = "v${finalAttrs.version}";
```
Oops, missed this one earlier.
