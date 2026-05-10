From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tt-umd: init 0.9.6
Date: Sun, 10 May 2026 00:28:04 +0000
Message-ID: <494239.rc3214088755@nixpkgs.nixlore.dev>
In-Reply-To: <494239.rc3210299624@nixpkgs.nixlore.dev>
References: <494239@nixpkgs.nixlore.dev> <494239.rc3210299624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494239#discussion_r3214088755
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanobind/default.nix b/pkgs/development/python-modules/nanobind/default.nix
> @@ -27,7 +27,7 @@
>  buildPythonPackage (finalAttrs: {
>    pname = "nanobind";
>    version = "2.12.0";
> -  pyproject = true;
> +  pyproject = false;

Ok, so working on https://github.com/NixOS/nixpkgs/pull/518530 I noticed that this bad but simple workaround would work too: https://github.com/nim65s/nixpkgs/commit/e49e4d2fcef88c86fd3dddbb7ece9dfca2958919
