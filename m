From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hk: add git to nativeCheckInputs, add sshine to maintainers
Date: Tue, 28 Jul 2026 13:24:34 +0000
Message-ID: <546621.rc3665857194@nixpkgs.nixlore.dev>
In-Reply-To: <546621.patch.35bda50e75d4@nixpkgs.nixlore.dev>
References: <546621@nixpkgs.nixlore.dev> <546621.patch.35bda50e75d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546621#discussion_r3665857194
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hk/hk/package.nix b/pkgs/by-name/hk/hk/package.nix
> @@ -10,6 +10,7 @@
>    libgit2,
>    openssl,
>    usage,
> +  git,

```suggestion
  gitMinimal,
```
Does `pkgs.gitMinimal` provide enough functionality?
