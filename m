From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] processing: Move to gradle-based build
Date: Wed, 25 Feb 2026 17:37:00 +0000
Message-ID: <466611.rc2854425789@nixpkgs.nixlore.dev>
In-Reply-To: <466611.patch.65cc689085e0@nixpkgs.nixlore.dev>
References: <466611@nixpkgs.nixlore.dev> <466611.patch.65cc689085e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466611#discussion_r2854425789
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/processing/package.nix b/pkgs/by-name/pr/processing/package.nix

```suggestion
    (fetchurl {
      # Remove after next release
      name = "dir-permissions";
      url = "https://github.com/processing/processing4/commit/9156f46974be1ff69ee3d1b6c5457e09477ea751.patch?full_index=1";
      hash = "sha256-jc6KWhal9zLHU7QWT26XUmIIF+2C3itiaflxUEazqBQ=";
    })
```
& remove the vendored `fix-permissions.patch` file
