From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.progressbar33: modernize and migrate to pyproject
Date: Fri, 22 May 2026 22:28:45 +0000
Message-ID: <523002.rc3291469829@nixpkgs.nixlore.dev>
In-Reply-To: <523002.patch.9937285f9653@nixpkgs.nixlore.dev>
References: <523002@nixpkgs.nixlore.dev> <523002.patch.9937285f9653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523002#discussion_r3291469829
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/progressbar33/default.nix b/pkgs/development/python-modules/progressbar33/default.nix
> @@ -2,25 +2,25 @@
> [...]
>    src = fetchPypi {
> -    inherit pname version;
> +    inherit (finalAttrs) pname version;
>      sha256 = "1zvf6zs5hzrc03p9nfs4p16vhilqikycvv1yk0pxn8s07fdhvzji";
>    };
>  
> -  # no tests implemented
> -  doCheck = false;

We want to keep this indicator 
```suggestion

  # no tests implemented
  doCheck = false;
```
