From: "KitsuneDev" <KitsuneDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steamvr-linux-fixes: 0.1.4 -> 0.2.1
Date: Tue, 01 Dec 2026 20:53:23 +0000
Message-ID: <590353.rc4760835036@nixpkgs.nixlore.dev>
In-Reply-To: <590353.rc4724826542@nixpkgs.nixlore.dev>
References: <590353@nixpkgs.nixlore.dev> <590353.rc4724826542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590353#discussion_r4760835036
X-GitHub-Login: KitsuneDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamvr-linux-fixes/package.nix b/pkgs/by-name/st/steamvr-linux-fixes/package.nix
> @@ -29,27 +29,15 @@ stdenv.mkDerivation (finalAttrs: {
>      vulkan-loader
>    ];
>  
> -  env.NIX_CFLAGS_LINK = "-Wl,-z,noexecstack";

Lovely, I did not know that! Thanks for letting me know!
