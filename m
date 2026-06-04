From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arena: refactor
Date: Thu, 04 Jun 2026 22:36:37 +0000
Message-ID: <528129.rc3359283525@nixpkgs.nixlore.dev>
In-Reply-To: <528129.patch.5c32d0a6b36a@nixpkgs.nixlore.dev>
References: <528129@nixpkgs.nixlore.dev> <528129.patch.5c32d0a6b36a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528129#discussion_r3359283525
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arena/package.nix b/pkgs/by-name/ar/arena/package.nix
> @@ -16,83 +16,83 @@
> [...]
> -    description = "Chess GUI for analyzing with and playing against various engines";
> -    longDescription = ''
> -      A free Graphical User Interface (GUI) for chess. Arena assists you in
> -      analyzing and playing games as well as in testing chess engines. It runs
> -      on Linux or Windows. Arena is compatible to Winboard protocol I, II and
> -      UCI protocol I, II. Furthermore, compatible to Chess960, DGT electronic
> -      chess board & DGT clocks and much more.
> +    installPhase = ''

```suggestion
    installPhase = ''
      runHook preInstall
```
can we add `runHook {pre,post}Install`?
