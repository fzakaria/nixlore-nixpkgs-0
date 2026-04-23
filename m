From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qalculate-gtk: fixing mac integration
Date: Thu, 23 Apr 2026 16:26:21 +0000
Message-ID: <512556.rc3132259058@nixpkgs.nixlore.dev>
In-Reply-To: <512556.patch.efcf03df083f@nixpkgs.nixlore.dev>
References: <512556@nixpkgs.nixlore.dev> <512556.patch.efcf03df083f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512556#discussion_r3132259058
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qa/qalculate-gtk/package.nix b/pkgs/by-name/qa/qalculate-gtk/package.nix
> @@ -16,29 +17,42 @@
> [...]
> +  version = "5.10.0";
>  
>    src = fetchFromGitHub {
>      owner = "qalculate";
>      repo = "qalculate-gtk";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-5rldVskEoCJi6SvBn4xbGUB9wb6lObToi8gN3e8FvHY=";
> +    hash = "sha256-JZfolSRLRLtv529f25lEPYOlz+y+EdRqKA0Y5d1dK3s=";

This diff hunk can be removed if you'll rebase upon latest `master`.
