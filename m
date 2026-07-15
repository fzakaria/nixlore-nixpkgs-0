From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nono: 0.61.0 -> 0.68.0
Date: Wed, 15 Jul 2026 14:43:42 +0000
Message-ID: <542243.rc3588237117@nixpkgs.nixlore.dev>
In-Reply-To: <542243.patch.8455bcf34d6d@nixpkgs.nixlore.dev>
References: <542243@nixpkgs.nixlore.dev> <542243.patch.8455bcf34d6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542243#discussion_r3588237117
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nono/package.nix b/pkgs/by-name/no/nono/package.nix
> @@ -9,21 +9,23 @@
>    dbus,
>  
>    writableTmpDirAsHomeHook,
> +  git,

```suggestion
  gitMinimal,
```
