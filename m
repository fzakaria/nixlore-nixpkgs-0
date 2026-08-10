From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: add fuse3
Date: Mon, 10 Aug 2026 15:23:30 +0000
Message-ID: <545238.rc3750878269@nixpkgs.nixlore.dev>
In-Reply-To: <545238.patch.da0b8de1946c@nixpkgs.nixlore.dev>
References: <545238@nixpkgs.nixlore.dev> <545238.patch.da0b8de1946c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545238#discussion_r3750878269
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/restic/package.nix b/pkgs/by-name/re/restic/package.nix
> @@ -16,19 +17,25 @@ buildGoModule (finalAttrs: {
> [...]
>    };
>  
>    patches = [
>      # The TestRestoreWithPermissionFailure test fails in Nix’s build sandbox
>      ./0001-Skip-testing-restore-with-permission-failure.patch
> +
> +    # Remove in next release
> +    # https://github.com/restic/restic/pull/21980

```suggestion
    # https://github.com/restic/restic/pull/22000
```
