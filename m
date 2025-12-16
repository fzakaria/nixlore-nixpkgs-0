From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gi-docgen: fix build with structuredAttrs, clean up
Date: Tue, 16 Dec 2025 22:57:33 +0000
Message-ID: <471476.rc2625022578@nixpkgs.nixlore.dev>
In-Reply-To: <471476.rc2625000411@nixpkgs.nixlore.dev>
References: <471476@nixpkgs.nixlore.dev> <471476.rc2625000411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471476#discussion_r2625022578
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gi-docgen/package.nix b/pkgs/by-name/gi/gi-docgen/package.nix
> @@ -27,7 +28,7 @@ python3.pkgs.buildPythonApplication rec {
>      ninja
>    ];
>  
> -  pythonPath = with python3.pkgs; [
> +  propagatedBuildInputs = with python3.pkgs; [

I do not know off the top of my head. Can you check the propagated build inputs file content?
