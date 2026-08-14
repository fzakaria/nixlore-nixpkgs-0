From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.formulas: init at 1.3.4
Date: Fri, 14 Aug 2026 15:50:12 +0000
Message-ID: <552348.rc3785284226@nixpkgs.nixlore.dev>
In-Reply-To: <552348.rc3784878056@nixpkgs.nixlore.dev>
References: <552348@nixpkgs.nixlore.dev> <552348.rc3784878056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552348#discussion_r3785284226
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bahttext/default.nix b/pkgs/development/python-modules/bahttext/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  unstableGitUpdater,
> +}:
> +
> +buildPythonPackage (finalAttrs: {
> +  pname = "bahttext";
> +  version = "1.0.2-unstable-2020-05-31";
> +  pyproject = true;
> +

done
