From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: fix linux-sandbox
Date: Tue, 18 Nov 2025 19:28:23 +0000
Message-ID: <461754.rc2539420859@nixpkgs.nixlore.dev>
In-Reply-To: <461754.patch.f49c090e9995@nixpkgs.nixlore.dev>
References: <461754@nixpkgs.nixlore.dev> <461754.patch.f49c090e9995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461754#discussion_r2539420859
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_8/package.nix b/pkgs/by-name/ba/bazel_8/package.nix
> @@ -90,6 +90,7 @@ let
>        unzip
>        which
>        zip
> +      bash

This would be also good to split into 2 PRs, one for default shell, and one for linux-sandbox, for a deeper look into use-cases, root causes, and possibility to add tests
