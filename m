From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroclaw: include zerocode terminal interface
Date: Wed, 16 Sep 2026 09:01:08 +0000
Message-ID: <563820.rc4024267568@nixpkgs.nixlore.dev>
In-Reply-To: <563820.patch.5d6eee547a59@nixpkgs.nixlore.dev>
References: <563820@nixpkgs.nixlore.dev> <563820.patch.5d6eee547a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563820#discussion_r4024267568
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zeroclaw/package.nix b/pkgs/by-name/ze/zeroclaw/package.nix
> @@ -11,6 +11,9 @@
>    writableTmpDirAsHomeHook,
>    gitMinimal,
>    versionCheckHook,
> +  makeWrapper,

```suggestion
  makeBinaryWrapper,
```
