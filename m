From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-runner: unbreak on darwin
Date: Tue, 09 Dec 2025 13:49:11 +0000
Message-ID: <468841.rc2602760782@nixpkgs.nixlore.dev>
In-Reply-To: <468841.patch.373c6b7009bc@nixpkgs.nixlore.dev>
References: <468841@nixpkgs.nixlore.dev> <468841.patch.373c6b7009bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468841#discussion_r2602760782
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/forgejo-runner/package.nix b/pkgs/by-name/fo/forgejo-runner/package.nix
> @@ -103,6 +105,7 @@ buildGoModule rec {
>        emilylange
>        christoph-heiss
>        tebriel
> +      nrabulinski

We will have to see how this interacts with #458892, but besides that, welcome!
