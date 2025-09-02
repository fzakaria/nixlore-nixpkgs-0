From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mpdris2: modernize
Date: Tue, 02 Sep 2025 09:09:42 +0000
Message-ID: <439442.rc2315435023@nixpkgs.nixlore.dev>
In-Reply-To: <439442.rc2315356004@nixpkgs.nixlore.dev>
References: <439442@nixpkgs.nixlore.dev> <439442.rc2315356004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439442#discussion_r2315435023
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpdris2/package.nix b/pkgs/by-name/mp/mpdris2/package.nix
> @@ -40,21 +40,28 @@ python3.pkgs.buildPythonApplication rec {
>      libnotify
>    ];
>  
> -  propagatedBuildInputs = with python3.pkgs; [
> +  propagatedBuildInputs = with python3Packages; [

even though it's `format = "other"`?
