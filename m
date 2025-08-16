From: "sefodopo" <sefodopo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oauth2-proxy: 7.9.0 -> 7.11.0
Date: Sat, 16 Aug 2025 19:54:59 +0000
Message-ID: <431331.rc2280574210@nixpkgs.nixlore.dev>
In-Reply-To: <431331.rc2277306530@nixpkgs.nixlore.dev>
References: <431331@nixpkgs.nixlore.dev> <431331.rc2277306530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431331#discussion_r2280574210
X-GitHub-Login: sefodopo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oauth2-proxy/package.nix b/pkgs/by-name/oa/oauth2-proxy/package.nix
> @@ -6,20 +6,16 @@
> [...]
> -    ./fix-tests-go-1.24.diff
> -  ];
> -
> -  vendorHash = "sha256-KIu/NSKaXLutlY8757haAlsyuHUZjkDZ6D10lJ08uCM=";
> +  vendorHash = "sha256-6Asydomg4Xz0JciRnODJSqVBtFAmpfMjDnr1JKr222o=";
>  
>    # Taken from https://github.com/oauth2-proxy/oauth2-proxy/blob/master/Makefile
>    ldflags = [ "-X main.VERSION=${version}" ];

Awesome! Didn't know about the versionCheckHook. I've added the commit and updated the message of the first commit. Thanks for the help!
