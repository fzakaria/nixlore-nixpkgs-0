From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slskd: Debloat
Date: Sun, 18 Oct 2026 18:48:17 +0000
Message-ID: <575701.rc4308248314@nixpkgs.nixlore.dev>
In-Reply-To: <575701.rc4308228618@nixpkgs.nixlore.dev>
References: <575701@nixpkgs.nixlore.dev> <575701.rc4308228618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575701#discussion_r4308248314
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slskd/package.nix b/pkgs/by-name/sl/slskd/package.nix
> @@ -33,7 +32,7 @@ buildDotnetModule rec {
>      npmHooks.npmConfigHook
>    ];
>  
> -  runtimeDeps = [ mono ];
> +  # runtimeDeps = [ mono ];

Good catch, i commented it out for testing and forgot to remove it fully :skull:
