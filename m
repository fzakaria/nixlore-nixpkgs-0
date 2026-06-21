From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable-tablet-driver: init at unstable-2025-10-28
Date: Sun, 21 Jun 2026 11:46:14 +0000
Message-ID: <509272.rc3448348213@nixpkgs.nixlore.dev>
In-Reply-To: <509272.patch.1cd4de234b6b@nixpkgs.nixlore.dev>
References: <509272@nixpkgs.nixlore.dev> <509272.patch.1cd4de234b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509272#discussion_r3448348213
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remarkable-tablet-driver/package.nix b/pkgs/by-name/re/remarkable-tablet-driver/package.nix

```suggestion
__structuredAttrs = true;
strictDeps = true;`
```

New package must have these two enabled.
