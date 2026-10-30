From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] romm: fix import error
Date: Fri, 30 Oct 2026 19:59:47 +0000
Message-ID: <580640.rc4427953095@nixpkgs.nixlore.dev>
In-Reply-To: <580640.rc4423749906@nixpkgs.nixlore.dev>
References: <580640@nixpkgs.nixlore.dev> <580640.rc4423749906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580640#discussion_r4427953095
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/romm/package.nix b/pkgs/by-name/ro/romm/package.nix
> @@ -108,6 +108,7 @@ stdenvNoCC.mkDerivation (
>            fastapi-pagination
>            gunicorn
>            httpx
> +          httpx2

Nope! Went ahead and changed that.
