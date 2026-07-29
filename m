From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry: fix tests broken due to virtualenv update
Date: Wed, 29 Jul 2026 19:44:27 +0000
Message-ID: <546940.rc3677574943@nixpkgs.nixlore.dev>
In-Reply-To: <546940.rc3672444346@nixpkgs.nixlore.dev>
References: <546940@nixpkgs.nixlore.dev> <546940.rc3672444346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546940#discussion_r3677574943
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poetry/plugins/poetry-plugin-export.nix b/pkgs/by-name/po/poetry/plugins/poetry-plugin-export.nix
> @@ -18,7 +18,7 @@ buildPythonPackage rec {
>      owner = "python-poetry";
>      repo = "poetry-plugin-export";
>      tag = version;
> -    hash = "sha256-KsvkM4hjG+jrdPVauXYdc6E87Gp7srMg/mJHpWRjaEs=";
> +    hash = "sha256-JFP44lMmJyS55dvMtxKvqctJ2Dt1NUJ+V4un/FHkIWw=";

In that case, updating the hash should be fine. Upstream diff is still https://github.com/python-poetry/poetry-plugin-export/compare/70a2f386a52687adee7353b51e59dd45aa319ee7...1.10.0.
