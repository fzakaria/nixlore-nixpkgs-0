From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taco: unstable-2022-08-02 -> 0-unstable-2025-04-14
Date: Wed, 06 May 2026 14:26:31 +0000
Message-ID: <514431.rc3196210440@nixpkgs.nixlore.dev>
In-Reply-To: <514431.patch.1e7b968a5a22@nixpkgs.nixlore.dev>
References: <514431@nixpkgs.nixlore.dev> <514431.patch.1e7b968a5a22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514431#discussion_r3196210440
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -19039,7 +19039,7 @@ self: super: with self; {
>  
>    taco = toPythonModule (
>      pkgs.taco.override {
> -      inherit (self) python;
> +      #inherit (self) python;

```suggestion
```
