From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kara: 0.8.0 -> 0.8.0-unstable-2026-02-20
Date: Sat, 21 Feb 2026 15:27:44 +0000
Message-ID: <492805.rc2836279810@nixpkgs.nixlore.dev>
In-Reply-To: <492805.patch.07b1a0c4078e@nixpkgs.nixlore.dev>
References: <492805@nixpkgs.nixlore.dev> <492805.patch.07b1a0c4078e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492805#discussion_r2836279810
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kara/package.nix b/pkgs/by-name/ka/kara/package.nix
> @@ -7,22 +7,41 @@
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "kara";
> -  version = "0.8.0";
> +  version = "2c9f7926d2da41324e9f56355be314a5c76fe022";

```suggestion
  version = "0.8.0-unstable-2026-02-20";
```
For untagged changes, this is the standard way of doing versions. See https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning.
