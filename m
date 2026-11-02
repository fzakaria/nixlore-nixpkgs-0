From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden-cli: manually prune deps
Date: Mon, 02 Nov 2026 02:33:46 +0000
Message-ID: <581914.rc4438442154@nixpkgs.nixlore.dev>
In-Reply-To: <581914.rc4437735070@nixpkgs.nixlore.dev>
References: <581914@nixpkgs.nixlore.dev> <581914.rc4437735070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581914#discussion_r4438442154
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-cli/package.nix b/pkgs/by-name/bi/bitwarden-cli/package.nix
> @@ -56,6 +54,9 @@ buildNpmPackage (finalAttrs: {
>      "--ignore-scripts"
>    ];
>  
> +  # We manually prune since the standard prune doesn't work for some reason

Added a note about this being an npm 11 issue.
