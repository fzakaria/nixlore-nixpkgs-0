From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devenv: fix build
Date: Mon, 08 Dec 2025 00:15:25 +0000
Message-ID: <468683.rc2596731581@nixpkgs.nixlore.dev>
In-Reply-To: <468683.rc2596346082@nixpkgs.nixlore.dev>
References: <468683@nixpkgs.nixlore.dev> <468683.rc2596346082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468683#discussion_r2596731581
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
> @@ -20,12 +20,16 @@ let
>    devenvNixVersion = "2.30.4";
>  
>    devenv_nix =
> -    (nixVersions.git.overrideSource (fetchFromGitHub {

> misc UX improvements, like flipped traces

Did you flip them back? IIRC we flipped them perhaps around the time you forked.
I think we might be emphasizing the wrong end when truncating, but it shows the innermost call at the bottom where the user looks.
