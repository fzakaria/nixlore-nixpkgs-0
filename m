From: "koffydrop" <koffydrop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Nushell updates
Date: Mon, 24 Aug 2026 16:37:43 +0000
Message-ID: <556007.rc3845499378@nixpkgs.nixlore.dev>
In-Reply-To: <556007.patch.c132f4a0b426@nixpkgs.nixlore.dev>
References: <556007@nixpkgs.nixlore.dev> <556007.patch.c132f4a0b426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556007#discussion_r3845499378
X-GitHub-Login: koffydrop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nushell/plugins/default.nix b/pkgs/by-name/nu/nushell/plugins/default.nix

```suggestion
  skim = callPackage ./skim/package.nix { };
  units = callPackage ./units/package.nix { };
}
// lib.optionalAttrs config.allowAliases {
  semver = throw "nushellPlugins.semver is EOL as starting with 0.114.0, nushell natively supports semver values.";
}
```
