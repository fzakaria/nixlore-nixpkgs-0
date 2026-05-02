From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] iscc: fix link issue
Date: Sat, 02 May 2026 11:19:20 +0000
Message-ID: <515784.rc3176548222@nixpkgs.nixlore.dev>
In-Reply-To: <515784.rc3176538116@nixpkgs.nixlore.dev>
References: <515784@nixpkgs.nixlore.dev> <515784.rc3176538116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515784#discussion_r3176548222
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/iscc/package.nix b/pkgs/by-name/is/iscc/package.nix
> @@ -62,7 +65,7 @@ stdenvNoCC.mkDerivation rec {
>      homepage = "https://jrsoftware.org/isinfo.php";
>      changelog = "https://jrsoftware.org/files/is6-whatsnew.htm";
>      license = lib.licenses.unfreeRedistributable;
> -    maintainers = [ ];
> +    maintainers = [ liberodark ];

Hi,

Yes have miss that on this PR thank.

Best Regards
