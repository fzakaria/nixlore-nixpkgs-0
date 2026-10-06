From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git{Minimal,SVN,Full,-doc}: move to by-name
Date: Tue, 06 Oct 2026 14:54:21 +0000
Message-ID: <567404.rc4196820486@nixpkgs.nixlore.dev>
In-Reply-To: <567404.rc4126811996@nixpkgs.nixlore.dev>
References: <567404@nixpkgs.nixlore.dev> <567404.rc4126811996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567404#discussion_r4196820486
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitMinimal/package.nix b/pkgs/by-name/gi/gitMinimal/package.nix
> @@ -0,0 +1,15 @@
> +{
> +  git,
> +  stdenv,
> +  curl,
> +  curlMinimal,
> +}:

Updated version using `...` now pushed.
