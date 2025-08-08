From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao: 2.3.1 -> 2.3.2
Date: Fri, 08 Aug 2025 17:43:46 +0000
Message-ID: <431937.rc2263665122@nixpkgs.nixlore.dev>
In-Reply-To: <431937.rc2263056973@nixpkgs.nixlore.dev>
References: <431937@nixpkgs.nixlore.dev> <431937.rc2263056973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431937#discussion_r2263665122
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openbao/package.nix b/pkgs/by-name/op/openbao/package.nix
> @@ -33,7 +33,6 @@ buildGoModule (finalAttrs: {
>  
>    ldflags = [
>      "-s"
> -    "-w"

Hi,

Is not needed in new version of Go.

Best Regards
