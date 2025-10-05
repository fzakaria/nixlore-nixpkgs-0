From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs.formats.plist: init
Date: Sun, 05 Oct 2025 21:24:03 +0000
Message-ID: <448839.rc2404674288@nixpkgs.nixlore.dev>
In-Reply-To: <448839.rc2404673293@nixpkgs.nixlore.dev>
References: <448839@nixpkgs.nixlore.dev> <448839.rc2404673293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448839#discussion_r2404674288
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/pkgs-lib/formats.nix b/pkgs/pkgs-lib/formats.nix
> @@ -1125,4 +1125,29 @@ optionalAttrs allowAliases aliases
>      else
>        throw "pkgs.formats.xml: Unknown format: ${format}";
>  
> +  plist =

or maybe its just my lack of knowledge... https://github.com/NixOS/nixpkgs/blob/5175ca40f3d5dfc972f8bbb16ec2a7f0195c3374/lib/generators.nix#L627
