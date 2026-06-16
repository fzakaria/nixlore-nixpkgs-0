From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zen-notes: init at v2.3.0
Date: Tue, 16 Jun 2026 19:49:55 +0000
Message-ID: <531304.rc3423591975@nixpkgs.nixlore.dev>
In-Reply-To: <531304.patch.c25f5c5a866f@nixpkgs.nixlore.dev>
References: <531304@nixpkgs.nixlore.dev> <531304.patch.c25f5c5a866f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531304#discussion_r3423591975
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zen-notes/package.nix b/pkgs/by-name/ze/zen-notes/package.nix
> @@ -0,0 +1,34 @@
> +{
> +  lib,
> +  appimageTools,
> +  fetchurl,

```suggestion
  fetchFromGitHub,
```
