From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.libquotient: 0.9.1 -> 0.9.5; fix use by library consumers
Date: Tue, 28 Oct 2025 19:01:47 +0000
Message-ID: <455083.rc2470732241@nixpkgs.nixlore.dev>
In-Reply-To: <455083.patch.9b6d78b4d933@nixpkgs.nixlore.dev>
References: <455083@nixpkgs.nixlore.dev> <455083.patch.9b6d78b4d933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455083#discussion_r2470732241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libquotient/default.nix b/pkgs/development/libraries/libquotient/default.nix
> @@ -23,9 +24,20 @@ stdenv.mkDerivation rec {
>      owner = "quotient-im";
>      repo = "libQuotient";
>      rev = version;

```suggestion
    tag = version;
```
