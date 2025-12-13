From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sasview: 5.0.6 -> 6.1.1
Date: Sat, 13 Dec 2025 17:02:44 +0000
Message-ID: <449089.rc2616416402@nixpkgs.nixlore.dev>
In-Reply-To: <449089.rc2616378618@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev> <449089.rc2616378618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089#discussion_r2616416402
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/sasview/default.nix b/pkgs/applications/science/misc/sasview/default.nix
> @@ -2,48 +2,90 @@
> [...]
> +    pyside-tools-rcc
> +    pyside-tools-uic
>    ];
>  
> -  propagatedBuildInputs = with python3.pkgs; [
> +  buildInputs = [ qt6.qtbase ];
> +
> +  dependencies = with python3.pkgs; [

The "For documentation" section should be unnecessary; the dependencies are from https://github.com/SasView/sasview/blob/main/build_tools/requirements.txt
