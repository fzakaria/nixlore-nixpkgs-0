From: "linnnus" <linnnus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-viewer: Update metadata
Date: Sat, 09 Aug 2025 15:14:46 +0000
Message-ID: <430366.rc2264815786@nixpkgs.nixlore.dev>
In-Reply-To: <430366.rc2249259928@nixpkgs.nixlore.dev>
References: <430366@nixpkgs.nixlore.dev> <430366.rc2249259928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430366#discussion_r2264815786
X-GitHub-Login: linnnus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/virt-viewer/package.nix b/pkgs/by-name/vi/virt-viewer/package.nix
> @@ -103,6 +103,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    meta = with lib; {
> +    homepage = "https://gitlab.com/virt-viewer/virt-viewer";

https://virt-manager.org/scm.html has this to say:

> virt-manager code is managed using the Git source control tool. The mainline development repository can be [viewed online here](https://github.com/virt-manager/virt-manager.git), and can be cloned with:
>
>   git clone https://github.com/virt-manager/virt-manager.git
>
> <mark>The virt-viewer project code is [hosted on gitlab.com](https://gitlab.com/virt-viewer/virt-viewer.git) and can be cloned with:</mark>
>
>   <mark>git clone https://gitlab.com/virt-viewer/virt-viewer.git</mark>
>
> To contribute to virt-viewer, please open a merge request.

So I assume the repository is the official one. I agree that https://virt-manager.org/ is more fitting, though.
