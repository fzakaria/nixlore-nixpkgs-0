From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.modules.mapAttrsOfSubmodule: init
Date: Tue, 08 Sep 2026 16:08:44 +0000
Message-ID: <561282.rc3959915669@nixpkgs.nixlore.dev>
In-Reply-To: <561282.patch.eab7314fbb8e@nixpkgs.nixlore.dev>
References: <561282@nixpkgs.nixlore.dev> <561282.patch.eab7314fbb8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561282#discussion_r3959915669
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1601,6 +1601,78 @@ let
>      else
>        f def;
>  
> +  /**
> +    Consume the `options` metadata of the submodules in `attrsOf submodule`.

How about something like:

```suggestion
    Maps the `options` metadata of each submodule in an `attrsOf submodule` option value
```

Map is a simple known term to most documentation readers. 

Whatever we pick, we did agree to use present tense active voice: "maps" "consumes" for docs.
