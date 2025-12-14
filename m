From: "HHR2020" <HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] typ2docx: init at 0.8.0; python3Packages.{saxonche, pdfservices-sdk}: init
Date: Sun, 14 Dec 2025 12:15:59 +0000
Message-ID: <467150.rc2616998797@nixpkgs.nixlore.dev>
In-Reply-To: <467150.rc2616404832@nixpkgs.nixlore.dev>
References: <467150@nixpkgs.nixlore.dev> <467150.rc2616404832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467150#discussion_r2616998797
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ty/typ2docx/package.nix b/pkgs/by-name/ty/typ2docx/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    owner = "sghng";
> +    repo = pname;
> +    tag = "v${version}";
> +    hash = "sha256-8Jb13qiS+dpyfJS4m2T6STzORs1VzRKwC8GGgEwiVtU=";
> +  };
> +
> +  lockFile = fetchurl {
> +    url = "https://github.com/sghng/typ2docx/releases/download/v${version}/Cargo.lock";

Update script needs `version`.
