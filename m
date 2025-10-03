From: "pcboy" <pcboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: pin textual to 5.3.0 to fix runtime
Date: Fri, 03 Oct 2025 13:11:55 +0000
Message-ID: <446069.rc2401864729@nixpkgs.nixlore.dev>
In-Reply-To: <446069.rc2401590122@nixpkgs.nixlore.dev>
References: <446069@nixpkgs.nixlore.dev> <446069.rc2401590122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446069#discussion_r2401864729
X-GitHub-Login: pcboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
> @@ -47,9 +62,9 @@ python3Packages.buildPythonApplication rec {
>        questionary
>        rich-click
>        sqlfmt
> -      textual
> -      textual-fastdatatable
> -      textual-textarea
> +      textual_5_3_0
> +      (textual-fastdatatable.override { textual = textual_5_3_0; })

Thanks, I pushed some changes.
