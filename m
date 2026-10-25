From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicale: 3.8.3 -> 3.9.0
Date: Sun, 25 Oct 2026 19:51:44 +0000
Message-ID: <578945.rc4372174264@nixpkgs.nixlore.dev>
In-Reply-To: <578945.patch.d49c583b26b9@nixpkgs.nixlore.dev>
References: <578945@nixpkgs.nixlore.dev> <578945.patch.d49c583b26b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578945#discussion_r4372174264
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicale/package.nix b/pkgs/by-name/ra/radicale/package.nix

```suggestion
    changelog = "https://github.com/Kozea/Radicale/releases/tag/${finalAttrs.src.tag}";
```

We probably want to link to this changelog from now on, the release notes seem to have more detailed info than what ends up in the changelog. At least it contains security fixes.
