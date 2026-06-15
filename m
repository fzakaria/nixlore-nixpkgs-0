From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koreader: 2025.10 -> 2026.03
Date: Mon, 15 Jun 2026 21:50:10 +0000
Message-ID: <532010.rc3416779363@nixpkgs.nixlore.dev>
In-Reply-To: <532010.patch.2b5d08293b1f@nixpkgs.nixlore.dev>
References: <532010@nixpkgs.nixlore.dev> <532010.patch.2b5d08293b1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532010#discussion_r3416779363
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koreader/package.nix b/pkgs/by-name/ko/koreader/package.nix

```suggestion
  inherit version;
  
  __structuredAttrs = true;
  strictDeps = true;
```
