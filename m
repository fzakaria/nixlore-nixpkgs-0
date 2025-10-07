From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix_2_29: drop
Date: Tue, 07 Oct 2025 13:32:39 +0000
Message-ID: <445335.rc2410656745@nixpkgs.nixlore.dev>
In-Reply-To: <445335.patch.713d48c1db8a@nixpkgs.nixlore.dev>
References: <445335@nixpkgs.nixlore.dev> <445335.patch.713d48c1db8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445335#discussion_r2410656745
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -209,11 +195,13 @@ lib.makeExtensible (
> [...]
>        // {
> -        nixComponents_2_27 = throw "nixComponents_2_27 has been removed. use nixComponents_git.";
> -        nix_2_24 = throw "nix_2_24 has been removed. use nix_2_28.";
> -        nix_2_26 = throw "nix_2_26 has been removed. use nix_2_28.";
> -        nix_2_27 = throw "nix_2_27 has been removed. use nix_2_28.";
> -        nix_2_25 = throw "nix_2_25 has been removed. use nix_2_28.";
> +        nixComponents_2_27 = throw "nixComponents_2_27 has been removed. use nixComponents_2_31.";
> +        nixComponents_2_29 = throw "nixComponents_2_27 has been removed. use nixComponents_2_31.";

```suggestion
        nixComponents_2_29 = throw "nixComponents_2_29 has been removed. use nixComponents_2_31.";
```
