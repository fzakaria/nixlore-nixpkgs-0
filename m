From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] serverpod_cli: init at 3.3.1
Date: Fri, 13 Feb 2026 14:23:39 +0000
Message-ID: <487828.rc2804480927@nixpkgs.nixlore.dev>
In-Reply-To: <487828.patch.edb06beb6ea3@nixpkgs.nixlore.dev>
References: <487828@nixpkgs.nixlore.dev> <487828.patch.edb06beb6ea3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487828#discussion_r2804480927
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/serverpod_cli/package.nix b/pkgs/by-name/se/serverpod_cli/package.nix

```suggestion
  src = fetchFromGitHub {
    owner = "serverpod";
    repo = "serverpod";
    tag = finalAttrs.version;
    hash = "sha256-4vpZiqvzhcAziElfzssw4bLYTO5/dhai3C8LEpn0eAo=";
  };
```

1. Useless comment
2. please use tag instead.
