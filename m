From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/installer: add new options to customize sd-card image creation
Date: Tue, 21 Oct 2025 13:36:56 +0000
Message-ID: <450774.rc2448342785@nixpkgs.nixlore.dev>
In-Reply-To: <450774.patch.f5ae72b1c104@nixpkgs.nixlore.dev>
References: <450774@nixpkgs.nixlore.dev> <450774.patch.f5ae72b1c104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450774#discussion_r2448342785
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/sd-card/sd-image.nix b/nixos/modules/installer/sd-card/sd-image.nix
> @@ -108,6 +108,20 @@ in
>        '';
>      };
>  
> +    rootFilesystem = mkOption {

```suggestion
    rootFilesystemCreator = mkOption {
```

I'm a bit unhappy with `rootFilesystem` name. I misses the meaning of `creator`, like in [factory method pattern](https://en.wikipedia.org/wiki/Factory_method_pattern). I'd suggest something along the lines of `rootFilesystemCreator`.
