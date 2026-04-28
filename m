From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gcsfs: cleanup, fix hash
Date: Tue, 28 Apr 2026 11:22:55 +0000
Message-ID: <513063.rc3153672445@nixpkgs.nixlore.dev>
In-Reply-To: <513063.rc3148399695@nixpkgs.nixlore.dev>
References: <513063@nixpkgs.nixlore.dev> <513063.rc3148399695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513063#discussion_r3153672445
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gcsfs/default.nix b/pkgs/development/python-modules/gcsfs/default.nix
> @@ -2,29 +2,36 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "fsspec";
>      repo = "gcsfs";
> -    tag = version;
> -    hash = "sha256-eTIAGPin7Ej+aar5ZXATeYfqQJrGnyWfUdBIfq5eq/c=";
> +    tag = finalAttrs.version;
> +    hash = "sha256-RLh3xFW/0qX5labJeUDsRRmQtnTdkvBS+gzJUJ1IP7k=";

Ok, weird indeed.
The hash is still valid at the time of writing.
