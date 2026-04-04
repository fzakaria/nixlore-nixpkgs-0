From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.docling-mcp: 1.3.3 -> 3.2.0
Date: Sat, 04 Apr 2026 20:05:10 +0000
Message-ID: <506426.rc3035989959@nixpkgs.nixlore.dev>
In-Reply-To: <506426@nixpkgs.nixlore.dev>
References: <506426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506426#discussion_r3035989959
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/docling-parse/default.nix b/pkgs/development/python-modules/docling-parse/default.nix
> @@ -23,16 +24,20 @@
> [...]
>      owner = "docling-project";
>      repo = "docling-parse";
>      tag = "v${version}";
> -    hash = "sha256-qxD3ryU1jXf8Gm5/IiG2NTOnRgA6HADPfgBj6Kn+Pj4=";
> +    hash = "sha256-HKhS6sIhUAr+VFo4jikQ1MMQpcLY6sS7RZaqcjaKvQc=";
>    };
>  
> +  patches = [

At first glance it looks like that `fetchpatch` could work with https://github.com/docling-project/docling-parse/commit/e922be4ef4af2053b27fa755407aeae7d85c2b9c
