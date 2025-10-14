From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivan: cmake 4 patch
Date: Tue, 14 Oct 2025 01:12:00 +0000
Message-ID: <451827.rc2427661591@nixpkgs.nixlore.dev>
In-Reply-To: <451827.patch.ec562ee7949b@nixpkgs.nixlore.dev>
References: <451827@nixpkgs.nixlore.dev> <451827.patch.ec562ee7949b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451827#discussion_r2427661591
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iv/ivan/package.nix b/pkgs/by-name/iv/ivan/package.nix
> @@ -10,6 +10,7 @@
>    libpng,
>    pcre,
>    makeDesktopItem,
> +  fetchpatch,

This is uneeded now :)
