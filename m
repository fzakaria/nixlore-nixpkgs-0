From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] draupnir: remove usage of mkYarnPackage, modernize
Date: Fri, 21 Nov 2025 16:12:55 +0000
Message-ID: <463630.rc2550277249@nixpkgs.nixlore.dev>
In-Reply-To: <463630.rc2549372780@nixpkgs.nixlore.dev>
References: <463630@nixpkgs.nixlore.dev> <463630.rc2549372780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463630#discussion_r2550277249
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
> @@ -1,107 +1,111 @@
> [...]
>    pname = "draupnir";
>    version = "2.7.1";
>  
>    src = fetchFromGitHub {
>      owner = "the-draupnir-project";
>      repo = "Draupnir";
> -    tag = "v${version}";
> +    tag = "v${finalAttrs.version}";

See #315337 for far more detail than I can write here but it is much better for if end-users need/want to override something.
