From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] versionCheckHook: Check for --version first
Date: Wed, 26 Nov 2025 16:16:24 +0000
Message-ID: <463218.rc2565630768@nixpkgs.nixlore.dev>
In-Reply-To: <463218.patch.58fec8268629@nixpkgs.nixlore.dev>
References: <463218@nixpkgs.nixlore.dev> <463218.patch.58fec8268629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463218#discussion_r2565630768
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/versionCheckHook/hook.sh b/pkgs/by-name/ve/versionCheckHook/hook.sh
> @@ -61,7 +61,7 @@ versionCheckHook(){
>          exit 2
>      fi
>      if [[ -z "${versionCheckProgramArg}" ]]; then
> -        for cmdArg in "--help" "--version"; do
> +        for cmdArg in "--version" "--help"; do

Here is the key change.
