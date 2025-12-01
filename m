From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faiss: optional builds for C API and shared libraries
Date: Mon, 01 Dec 2025 13:50:49 +0000
Message-ID: <466688.rc2577162390@nixpkgs.nixlore.dev>
In-Reply-To: <466688.patch.3cf6067b8662@nixpkgs.nixlore.dev>
References: <466688@nixpkgs.nixlore.dev> <466688.patch.3cf6067b8662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466688#discussion_r2577162390
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fa/faiss/package.nix b/pkgs/by-name/fa/faiss/package.nix
> @@ -3,11 +3,13 @@
>    config,
>    fetchFromGitHub,
>    stdenv,
> +  capiSupport ? false,

Does it cost much to enable it by default?
