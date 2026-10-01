From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildstream-plugins-community: init at 2.3.3
Date: Thu, 01 Oct 2026 21:17:12 +0000
Message-ID: <510072.rc4160575651@nixpkgs.nixlore.dev>
In-Reply-To: <510072.patch.5c51708c8c96@nixpkgs.nixlore.dev>
References: <510072@nixpkgs.nixlore.dev> <510072.patch.5c51708c8c96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510072#discussion_r4160575651
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/buildstream-plugins-community.nix b/nixos/tests/buildstream-plugins-community.nix
> @@ -0,0 +1,89 @@
> +{ pkgs, lib, ... }:
> +let
> +  bstPluginsCommunity = pkgs.python3Packages.buildstream-plugins-community;
> +
> +  # These reach out to gitlab.com to download real files (bazel manifest
> +  # fetches, git-lfs test repo), which isn't possible in this VM either.
> +  deselectedTests = [

```suggestion
  deselectedTests = [
    # These reach out to gitlab.com to download real files (bazel manifest
    # fetches, git-lfs test repo), which isn't possible in this VM either.
```
