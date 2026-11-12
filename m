From: "georgyo" <georgyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] major updates 2026-08-18
Date: Thu, 12 Nov 2026 16:57:11 +0000
Message-ID: <554025.rc4553577611@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025#discussion_r4553577611
X-GitHub-Login: georgyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/botocore/default.nix b/pkgs/development/python-modules/botocore/default.nix
> @@ -20,14 +20,14 @@
> [...]
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "boto";
>      repo = "botocore";
>      tag = version;
> -    hash = "sha256-avuv1uXKMeSr3SL+BI9XW8tDCQM/dlXFn590di3S03k=";
> +    hash = "sha256-TfrwQiVf7Uc298xllNUcyjAk4btDcjSWVrXt2gfHGew=";

boto3 and awscli are pinned to the version bump here:
https://github.com/NixOS/nixpkgs/blob/f06d63a2d18feda638b8b79ad64fd4d0a6ef2222/pkgs/development/python-modules/boto3/default.nix#L19-L29

But the hash for those was not updated. At the time of writing, a month after this feature got released, those are still pointing to the 1.42.31 hashes.
