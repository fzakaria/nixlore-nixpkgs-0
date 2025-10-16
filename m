From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets: 2.5.0 -> 2.5.1
Date: Thu, 16 Oct 2025 02:49:49 +0000
Message-ID: <452251.rc2434414679@nixpkgs.nixlore.dev>
In-Reply-To: <452251.patch.d646b67f5bb5@nixpkgs.nixlore.dev>
References: <452251@nixpkgs.nixlore.dev> <452251.patch.d646b67f5bb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452251#discussion_r2434414679
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/common.nix b/pkgs/tools/audio/beets/common.nix
> @@ -103,6 +103,8 @@ python3Packages.buildPythonApplication {
>        platformdirs
>        pyyaml
>        unidecode
> +      # Can be built without it, but: https://github.com/NixOS/nixpkgs/issues/437308

I'd try to at least summarize what the URL is all about or why it was linked. From reading just the source it's not apparent.
