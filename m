From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spec-kit: init at 0.0.86
Date: Wed, 12 Nov 2025 15:45:32 +0000
Message-ID: <460846.rc2518836536@nixpkgs.nixlore.dev>
In-Reply-To: <460846.rc2517338782@nixpkgs.nixlore.dev>
References: <460846@nixpkgs.nixlore.dev> <460846.rc2517338782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460846#discussion_r2518836536
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spec-kit/package.nix b/pkgs/by-name/sp/spec-kit/package.nix
> @@ -0,0 +1,53 @@
> +{
> +  lib,
> +  python3,
> +  fetchFromGitHub,
> +  nix-update-script,
> +}:
> +
> +python3.pkgs.buildPythonApplication rec {

nuh-uh, i referred to all instances of `python3.pkgs` in this file (also adjust the top args too)
