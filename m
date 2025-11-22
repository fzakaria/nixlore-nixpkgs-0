From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] various: maintenance updates for multiple packages
Date: Sat, 22 Nov 2025 16:15:31 +0000
Message-ID: <464036.rc2553219609@nixpkgs.nixlore.dev>
In-Reply-To: <464036.patch.0a5afb7650a8@nixpkgs.nixlore.dev>
References: <464036@nixpkgs.nixlore.dev> <464036.patch.0a5afb7650a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464036#discussion_r2553219609
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cista/package.nix b/pkgs/by-name/ci/cista/package.nix
> @@ -5,26 +5,26 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ cmake ];
>  
>    cmakeFlags = [ "-DCISTA_INSTALL=ON" ];
>  
> -  meta = with lib; {
> +  meta =  {

Extra whitespace after `meta =`. Should be `meta = {` not `meta =  {`.
```suggestion
  meta = {
```
