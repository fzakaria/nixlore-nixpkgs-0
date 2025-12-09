From: "braindefender" <braindefender@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superfile: 1.3.3 -> 1.4.0
Date: Tue, 09 Dec 2025 23:40:54 +0000
Message-ID: <468823.rc2604707444@nixpkgs.nixlore.dev>
In-Reply-To: <468823.rc2597185974@nixpkgs.nixlore.dev>
References: <468823@nixpkgs.nixlore.dev> <468823.rc2597185974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468823#discussion_r2604707444
X-GitHub-Login: braindefender
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/superfile/package.nix b/pkgs/by-name/su/superfile/package.nix
> @@ -19,17 +20,17 @@ buildGoModule {
> [...]
>  
>    ldflags = [
>      "-s"
>      "-w"
>    ];
>  
> -  nativeBuildInputs = [ exiftool ];
> +  nativeBuildInputs = [ exiftool zoxide ];

Yes, you are right, these should be `nativeCheckInputs`. Didn't know about this field. Thanks.
