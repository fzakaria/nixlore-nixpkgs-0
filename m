From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdl: allow click >= 8.2.0, enable across linux and darwin
Date: Sun, 26 Oct 2025 20:33:22 +0000
Message-ID: <454624.rc2464099416@nixpkgs.nixlore.dev>
In-Reply-To: <454624.rc2464085801@nixpkgs.nixlore.dev>
References: <454624@nixpkgs.nixlore.dev> <454624.rc2464085801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454624#discussion_r2464099416
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/anchor/default.nix b/pkgs/development/python-modules/anchor/default.nix
> @@ -5,7 +5,7 @@
>    setuptools,
>  }:
>  buildPythonPackage {
> -  pname = "anchor-kr";
> +  pname = "anchor";

Abandoned that change. Back to `anchor-kr`.
