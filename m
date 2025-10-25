From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] knobkraft-orm: init at 2.7.1
Date: Sat, 25 Oct 2025 01:49:57 +0000
Message-ID: <454672.rc2462341588@nixpkgs.nixlore.dev>
In-Reply-To: <454672@nixpkgs.nixlore.dev>
References: <454672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454672#discussion_r2462341588
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14703,6 +14703,8 @@ with pkgs;
>  
>    duden = python3Packages.toPythonApplication python3Packages.duden;
>  
> +  knobkraft-orm = recurseIntoAttrs (callPackage ../applications/audio/knobkraft-orm/default.nix { });

```suggestion
  knobkraft-orm = callPackage ../applications/audio/knobkraft-orm { };
```
