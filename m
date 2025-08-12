From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtkclient: init at 2.0.1-unstable-2025-09-26
Date: Tue, 12 Aug 2025 01:25:15 +0000
Message-ID: <432318.rc2268357891@nixpkgs.nixlore.dev>
In-Reply-To: <432318.patch.2c40a3091b1e@nixpkgs.nixlore.dev>
References: <432318@nixpkgs.nixlore.dev> <432318.patch.2c40a3091b1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432318#discussion_r2268357891
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mt/mtkclient/package.nix b/pkgs/by-name/mt/mtkclient/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  lib,
> +  fetchFromGitHub,
> +  python3Packages,
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "mtkclient";
> +  version = "2.0.2";

You can also just pin the latest commit and set `version` to `0-unstable-xxxx-xx-xx`.
