From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esphome: fix compilation for esp-idf framework devices
Date: Mon, 13 Oct 2025 19:41:24 +0000
Message-ID: <451760.rc2427184745@nixpkgs.nixlore.dev>
In-Reply-To: <451760.patch.58ff8a7e7213@nixpkgs.nixlore.dev>
References: <451760@nixpkgs.nixlore.dev> <451760.patch.58ff8a7e7213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451760#discussion_r2427184745
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esphome/package.nix b/pkgs/by-name/es/esphome/package.nix
> @@ -167,6 +151,11 @@ python.pkgs.buildPythonApplication rec {
>  
>    doInstallCheck = true;
>  
> +  disabledTestPaths = [

Why was this moved?
