From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexer: init 1.0.7
Date: Sat, 25 Apr 2026 22:20:17 +0000
Message-ID: <513472.rc3142658386@nixpkgs.nixlore.dev>
In-Reply-To: <513472.patch.cd42b3b3c365@nixpkgs.nixlore.dev>
References: <513472@nixpkgs.nixlore.dev> <513472.patch.cd42b3b3c365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513472#discussion_r3142658386
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexer/package.nix b/pkgs/by-name/he/hexer/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = {
> +    description = "Multi-buffer editor for binary files with a Vi-like interface";
> +    longDescription = ''
> +      Hexer is a multi-buffer editor for binary files for Unix-like systems
> +      that displays its buffer(s) as a hex dump.  The user interface is kept
> +      similar to vi/ex.
> +    '';
> +    homepage = "https://gitlab.com/hexer/hexer";

```suggestion
    homepage = "https://devel.ringlet.net/editors/hexer";
```

There seems to be an official homepage other than the GitLab.
