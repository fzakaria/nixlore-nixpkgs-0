From: "mzonski" <mzonski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coolercontrol: 2.1.0 -> 3.0.1
Date: Sat, 25 Oct 2025 11:02:43 +0000
Message-ID: <455317.rc2462719611@nixpkgs.nixlore.dev>
In-Reply-To: <455317.rc2462688511@nixpkgs.nixlore.dev>
References: <455317@nixpkgs.nixlore.dev> <455317.rc2462688511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455317#discussion_r2462719611
X-GitHub-Login: mzonski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/coolercontrol/coolercontrol-liqctld.nix b/pkgs/applications/system/coolercontrol/coolercontrol-liqctld.nix
> @@ -1,34 +0,0 @@
> [...]
> -  inherit version src;
> -  sourceRoot = "${src.name}/coolercontrol-liqctld";
> -  format = "pyproject";
> -
> -  nativeBuildInputs = with python3.pkgs; [ setuptools ];
> -
> -  propagatedBuildInputs = with python3.pkgs; [
> -    liquidctl

Thank you for catching that - you are, of course right.
https://github.com/user-attachments/assets/2ffa76f8-9fac-4c05-a4df-d98da1b3bdcd

I haven't seen this error because I am not monitoring my devices using liquidctl, but I will enable it, test, and make the update.
