From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ustreamer: add withPython option
Date: Sun, 23 Nov 2025 03:16:24 +0000
Message-ID: <430471.rc2553727826@nixpkgs.nixlore.dev>
In-Reply-To: <430471.patch.edd83ee480ce@nixpkgs.nixlore.dev>
References: <430471@nixpkgs.nixlore.dev> <430471.patch.edd83ee480ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430471#discussion_r2553727826
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/us/ustreamer/package.nix b/pkgs/by-name/us/ustreamer/package.nix
> @@ -16,8 +16,11 @@
>    nixosTests,
>    systemdLibs,
>    which,
> +  python3,
> +  python3Packages,

```suggestion
  python3Packages,
```
adding both makes it easy to miss one and mix python versions which must be avoided at all cost
