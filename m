From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] arandr: spring cleaning
Date: Sat, 29 Nov 2025 19:48:56 +0000
Message-ID: <466324.rc2573160518@nixpkgs.nixlore.dev>
In-Reply-To: <466324.patch.4f5fe642fa58@nixpkgs.nixlore.dev>
References: <466324@nixpkgs.nixlore.dev> <466324.patch.4f5fe642fa58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466324#discussion_r2573160518
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arandr/package.nix b/pkgs/by-name/ar/arandr/package.nix
> @@ -62,7 +75,7 @@ buildPythonApplication rec {
>      changelog = "https://gitlab.com/arandr/arandr/-/blob/${src.tag}/ChangeLog";
>      description = "Simple visual front end for XRandR";
>      homepage = "https://christian.amsuess.com/tools/arandr/";
> -    license = lib.licenses.gpl3;
> +    license = lib.licenses.gpl3Plus;

Weird that GitLab shows that "This project is licensed under the GNU General Public License v3.0 **only**.". But reading the license or the README you linked, it does allow later versions, thanks for fixing it.
