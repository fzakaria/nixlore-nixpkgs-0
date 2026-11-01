From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aws-lc: allow building with prefixed symbols
Date: Sun, 01 Nov 2026 00:31:09 +0000
Message-ID: <581545.rc4433852137@nixpkgs.nixlore.dev>
In-Reply-To: <581545.patch.8e5d4ae1947a@nixpkgs.nixlore.dev>
References: <581545@nixpkgs.nixlore.dev> <581545.patch.8e5d4ae1947a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581545#discussion_r4433852137
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/aw/aws-lc/package.nix b/pkgs/by-name/aw/aws-lc/package.nix

```suggestion
    pkgConfigModules = [
      "aws-lc"
      "libcrypto-awslc"
      "libssl-awslc"
    ];
```
[optional, can clean up later]
