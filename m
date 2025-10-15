From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages: define tcl8Packages and tcl9Packages
Date: Wed, 15 Oct 2025 16:01:37 +0000
Message-ID: <433414.rc2433163180@nixpkgs.nixlore.dev>
In-Reply-To: <433414.patch.c1b246b8fc71@nixpkgs.nixlore.dev>
References: <433414@nixpkgs.nixlore.dev> <433414.patch.c1b246b8fc71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433414#discussion_r2433163180
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6617,10 +6617,21 @@ with pkgs;
>    tcl-8_6 = callPackage ../development/interpreters/tcl/8.6.nix { };
>    tcl-9_0 = callPackage ../development/interpreters/tcl/9.0.nix { };
>  
> -  # We don't need versioned package sets thanks to the tcl stubs mechanism

Let's keep a comment like this to explain why we don't also have minor versions:

```suggestion
# We don't need versioned package sets for minor versions thanks to the tcl stubs mechanism
```
