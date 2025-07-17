From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixVersions.nix_2_26: drop
Date: Thu, 17 Jul 2025 11:06:08 +0000
Message-ID: <425883.rc2213042907@nixpkgs.nixlore.dev>
In-Reply-To: <425883.patch.c5855ad1b34f@nixpkgs.nixlore.dev>
References: <425883@nixpkgs.nixlore.dev> <425883.patch.c5855ad1b34f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425883#discussion_r2213042907
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -271,6 +265,7 @@ lib.makeExtensible (
>        )
>        // {
>          nixComponents_2_27 = throw "nixComponents_2_27 has been removed. use nixComponents_git.";
> +        nix_2_26 = throw "nix_2_27 has been removed. use nix_2_28.";

```suggestion
        nix_2_26 = throw "nix_2_26 has been removed. use nix_2_28.";
```
