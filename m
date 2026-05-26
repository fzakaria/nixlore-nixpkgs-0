From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] j2cli: drop
Date: Tue, 26 May 2026 20:45:02 +0000
Message-ID: <523688.rc3306740673@nixpkgs.nixlore.dev>
In-Reply-To: <523688.patch.d0607e86fb5a@nixpkgs.nixlore.dev>
References: <523688@nixpkgs.nixlore.dev> <523688.patch.d0607e86fb5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523688#discussion_r3306740673
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yadm/package.nix b/pkgs/by-name/ya/yadm/package.nix
> @@ -129,7 +126,7 @@ resholve.mkDerivation (finalAttrs: {
>                with properly in binlore and/or resholve.
>        */
>        execer = [
> -        "cannot:${j2cli}/bin/j2"
> +        "cannot:j2"

```suggestion
```

Don't need lore if executable isn't present.
