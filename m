From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] packages-config.nix: don't index stuff thats not getting evaled
Date: Sun, 17 Aug 2025 16:11:58 +0000
Message-ID: <434501.rc2280937145@nixpkgs.nixlore.dev>
In-Reply-To: <434501.patch.288d13a9cebc@nixpkgs.nixlore.dev>
References: <434501@nixpkgs.nixlore.dev> <434501.patch.288d13a9cebc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434501#discussion_r2280937145
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

Commit message:

```diff
-packages-config.nix: eval stuff thats appreaing on search.nixos.org 
+packages-config.nix: eval stuff that's appearing on search.nixos.org
```
