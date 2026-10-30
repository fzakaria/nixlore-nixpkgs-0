From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] romm: fix import error
Date: Fri, 30 Oct 2026 12:46:23 +0000
Message-ID: <580640.rc4423749906@nixpkgs.nixlore.dev>
In-Reply-To: <580640.patch.4ba1433a42f1@nixpkgs.nixlore.dev>
References: <580640@nixpkgs.nixlore.dev> <580640.patch.4ba1433a42f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580640#discussion_r4423749906
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/romm/package.nix b/pkgs/by-name/ro/romm/package.nix
> @@ -108,6 +108,7 @@ stdenvNoCC.mkDerivation (
>            fastapi-pagination
>            gunicorn
>            httpx
> +          httpx2

I think that `httpx` should probably be removed, since it was replaced by `httpx2` in https://github.com/rommapp/romm/commit/3206bc541f900918e2121ef4f0a80cea28f38d03#diff-50c86b7ed8ac2cf95bd48334961bf0530cdc77b5a56f852c5c61b89d735fd711

Does removing it cause any issues?
